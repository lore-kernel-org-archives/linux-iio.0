Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986403;
	b=MUtKmPB5NbDaZ1n1+2uMvqLReeroqM0OGzFOx6GTiaNknDvS4pfuj14wfp5DTRjp2yxz
	 azapJpwQr7+COWS1FXLjMUB3egweMPn60FvfWjhxKl82oz5k6HUkA1xb7zLYL+45+QL2V
	 7q7BLHHtiedNjUi2gm2mukEozKF9gq1s5Rtazo3WPFBKLIO069iGm0865UBTFMxjK7ua3
	 OLkecC+BDmo7G8lISd/BHIPTr6k7Ot0Th/Q2/5qlRX5sQP1BU+/XBpqOoTVUp8CyCgwRn
	 pRJeU9mNvIJcSXrduE6v9O5nHbbO3PTCESacDHCa+PjAQ3z4CF09JQ6VDDqYxxJZKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986403;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cs2mqGjsT/nsKQcmhT0K5UeCh32AUM+6V/GyQEaqHF4=;
	b=ejL161myErexg1Yn+4jQZY86iuaLYNUMC9kceaArFukix3nKeRmvYC6G0Vcqbt31lVtZ
	 QkMUni9rFqXaadNRMEdX3oWZXAbnIEZ2jcQIyYW6uLnlAiGDwKK8QhpBemRtsQiVRmltr
	 vUeuMDrZqOn73GtPLLgEA1HLR+nM/DebhmK/RhMB1Ur4J66QSI7C3hXucZb0UP3qRotP3
	 hystUoCtEm50lEJFtDe4sm/7rxcwDDgSSwnDiTAIe9ygT2889F/sGTcxIkOaqeN0cW1hJ
	 noR39hLYZaDTXYgieioKbq4uVK5DF2VRHShnw+Ki2cPtq49PxMhyKHXVax6dIA6YS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oza1tHjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D67E606A32C;
	Sun, 29 Nov 2026 21:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oza1tHjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23E01F00897;
	Sun, 29 Nov 2026 21:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986402;
	bh=cs2mqGjsT/nsKQcmhT0K5UeCh32AUM+6V/GyQEaqHF4=;
	h=From:Subject:Date:To:Cc;
	b=Oza1tHjSBEyKTSp+XmKMLbPIuEfi7xOw5U/KX8QqlupJLNuW0pvZvvmNtR+8UTPps
	 kAoXRS278K18W4Fk89qeY8ysxOVg2OEjcOp5rFA4b+5oh9Qw8GdRDdttoefpgUUYg3
	 8giknna/INAxUBF99z9IthiDVuV4Jj8FnZTCj35Z7HpU4HIGCm9GqsQBitjk5CpWQ7
	 LwDHnyFCWfLIOQbTVyCK2BZoTG6kgPsgX+vE0EUfEeTVD767HnjPPqyPp2tMv+7IPi
	 0ar8pag+2h++w1BFVx5c4ZOO/D9nBt28QAjDlxaL41FBa/CbWAbQYl6BD7K2gbkDiN
	 cRiKeHbAWByvA==
From: Jonathan Cameron <jic23@kernel.org>
Subject: [PATCH 00/25] IIO: Various fixes mostly related to buffered
 capture.
Date: Sun, 29 Nov 2026 21:06:11 +0000
Message-Id: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPhtossXGXkV8iHaqKxhLVktBv
 Htj+/gx/LOTIgmU7sVOCW9RWWKGLQvqxxAHGHlkk7u4ylpXmxmqEgfzlA+U2bFhf4X3t8C26ih
 3r4TfmLOm/Vu3bkK/nkd0HF82m5J+dQAAAA==
X-Change-ID: 20261129-messing-fixes3323-384e887a316b
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4212;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=yNyzB+FSUD2ubrmtKTnaJGoJkt6AGiwGgmNEpe8c514=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZsuO15oanjqQPTnBRW9XOSQG+3NADw2RKw
 QwZAcrDewKJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiBdDD/45WRQjEz6rkxxW5U7LtA2viDbn9B80vBr5W+y9f2enlj0
 LGSptcjfDY6q8unOlzWZPUdSsOybmPae1zL2Y0pTC63YeZ3sMpp6N6qW65X7eihkX5zkPDF61Az
 oT457wU5GKIpCkbr6/cCyQrYR3/cQKGeM0sLmoKEDCs23eydbAV4N+ccUN6es/cIV54xSO5QCYX
 E5/nyURtfHGtIb36I9R+q7F+7HyWlRQvbLGCHoXES5aqEBmZqCvxrLe7O5aVoP36HREjRvDG82l
 rSmF1KIzgGg8ngBKI1AC3FtrOqA8YBwrnkDtzOBleWPbYHnd0a+JpM0RvRTyKTCO3ig8bu/g7wH
 +NfV4NQkdFoo1r+QWdUOf+KnLvumQggD+0rThwZfoIsyNKhvfW+1apo+lJWY7AB7/OdjqLy1htJ
 /YxenlCqsFvgBtj0ejtrxqtL0afViI5v/23KuWDddYY3KX8MulyPlsljhVz9KpdDH/7X+rdT7aE
 7a5u2/INGSG/3zZem7PRTWFPvs+vf6IdawFDu5aX1oRO6vYmgPBreBRyGv3/PGiAZqWxWkbjwsE
 BReb9r3ess7lZiANk/xdBjcAQDqKju7HtXDni0Mif48i/gVvwmZ2E+3tn4arSjgu85UQTlVQHbi
 b6TgXJsUHstXnoYZZVcVxwQi672kuRwu8InFS1w==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

I havee pulled this lot out as precursors of a major rework I plan to
post shortly.  That finally proposes a path to get rid of the need to
call iio_trigger_notify_done() in most cases and allows a lot of
related code improvements.

There are a couple of patches in here that are 'probably not' fixes.
That is I couldn't establish that bad things happen as opposed to ones
outside of the intent of the driver author.

Anyhow, please take a look. All LLM assisted (though I rewrote some
commit messages for brevity and to add more commentary).
Build tested only.

I may hold off on sending the actual rework for a while given I'm dumping
this set of fixes on the already overburdened reviewers!

Thanks

Jonathan

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Jonathan Cameron (25):
      iio: adc: ti-ads131e08: fix the size of the scan buffer
      iio: potentiostat: lmp91000: fix NULL deref setting immutable trigger
      iio: light: vl6180: notify trigger when reading data fails
      iio: accel: bma220: return error if triggered buffer setup fails
      iio: adc: ti-adc084s021: don't push stale data if the conversion fails
      iio: adc: ti-ads124s08: don't push data if reading a channel fails
      iio: adc: ti-ads8688: don't push an error code as a sample
      iio: adc: ti-ads8688: take the lock in the trigger handler
      iio: adc: ti-ads8688: fix the endianness in the channel description
      iio: accel: sca3300: hold the lock across error handling in register access
      iio: imu: adis16400: don't push stale data if the SPI transfer fails
      iio: light: si1145: return IRQ_NONE if no interrupt is flagged
      iio: magnetometer: als31300: print the regmap error code on read failure
      iio: magnetometer: tlv493d: fix polling for valid data
      iio: proximity: isl29501: don't push uninitialized data on read failure
      iio: pressure: rohm-bm1390: only return IRQ_NONE if data ready is not set
      iio: accel: kxcjk-1013: claim direct mode for raw reads
      iio: accel: mma7455: claim direct mode for raw reads
      iio: accel: mxc4005: claim direct mode for raw reads
      iio: accel: stk8ba50: claim direct mode for raw reads
      iio: chemical: scd30: claim direct mode before taking the lock in read_raw()
      iio: humidity: hdc100x: claim direct mode before taking the lock in read_raw()
      iio: light: as73211: claim direct mode before taking the lock in write_raw()
      iio: light: veml6046x00: claim direct mode before starting a single read
      iio: magnetometer: bmc150_magn: claim direct mode for raw reads

 drivers/iio/accel/bma220_core.c        |  2 +-
 drivers/iio/accel/kxcjk-1013.c         | 36 ++++++++++++++++++----------------
 drivers/iio/accel/mma7455_core.c       |  7 +++++--
 drivers/iio/accel/mxc4005.c            |  7 +++++--
 drivers/iio/accel/sca3300.c            | 12 ++++++------
 drivers/iio/accel/stk8ba50.c           | 18 +++++++++--------
 drivers/iio/adc/ti-adc084s021.c        |  5 ++++-
 drivers/iio/adc/ti-ads124s08.c         | 21 ++++++++++++++++----
 drivers/iio/adc/ti-ads131e08.c         | 11 ++++-------
 drivers/iio/adc/ti-ads8688.c           | 13 ++++++++++--
 drivers/iio/chemical/scd30_core.c      | 26 +++++++++++++++---------
 drivers/iio/humidity/hdc100x.c         | 10 +++++++---
 drivers/iio/imu/adis16400.c            |  6 ++++--
 drivers/iio/light/as73211.c            | 13 +++++-------
 drivers/iio/light/si1145.c             |  2 +-
 drivers/iio/light/veml6046x00.c        | 14 ++++++-------
 drivers/iio/light/vl6180.c             |  3 ++-
 drivers/iio/magnetometer/als31300.c    |  2 +-
 drivers/iio/magnetometer/bmc150_magn.c |  3 ++-
 drivers/iio/magnetometer/tlv493d.c     |  2 +-
 drivers/iio/potentiostat/lmp91000.c    | 14 ++++++-------
 drivers/iio/pressure/rohm-bm1390.c     | 14 ++++++++-----
 drivers/iio/proximity/isl29501.c       |  7 ++++++-
 23 files changed, 151 insertions(+), 97 deletions(-)
---
base-commit: 7083dbb93943f4a468d35bbdb4f1d523a3069f2b
change-id: 20261129-messing-fixes3323-384e887a316b

Best regards,
--  
Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

