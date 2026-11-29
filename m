Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986464;
	b=ItuS5iHv7lkZ6rZ4G49uuFZljVgH2dckkaI/s9dkFvQgqM5BDpTLVwuF+ZtIaXqbtW+t
	 vTJ1Wmo+4mvVR/ahZjSYWkMlBh08ZQ5IL9FSPf1D+QcZcojkAMwtR83sw0pnXqdxnP61R
	 F2DVnmeT2cNuuvvXWifMo0XSRQv8o0AZfeSw5QBodV5nqa7bIXeDaApqQEaION8IkUYrU
	 FqedEAtQN3SGlMKExgrtzjOkpqVviy2Ze+EhGY6nrAPfAOh+5C0oMiAqrMFUciwLIzD7s
	 tMKpNevzvFb0PdqqXSD8bjHDg1jHvo6PXBrkdFHRp8YKt2LQLH9VgBzUPiNAh6/TjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986464;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tDMtcFnACMcaA8nCCyf4atqQhRw/OLZO7pdZ7pcb+zM=;
	b=p3S09IQDfsq+1ALIGYpljBvtHMgqLjK9AGA5IFoBBTCPQs8MkcRDIu8EfjIlI7Arm1qO
	 EkMQPmiRXoZqOoIIdz1auAHqEg++1HEUGWDM1ctYv3hOznof9IRntzjxonFcgYUXQm7XZ
	 4eBNnlLigKRDx8+r7MAnbtFOBxiMkb+zLJjoKsV9ABePW0w6FF5nm8Rg5ntY7WzLJs5DB
	 na0G/iW3Gcr8YFUwTNCIyZ1k9sotLETkgLIwLiWUurqIaIQXcq7pMyZXOO5tqa39bRFG/
	 3Il4AoSP/FQHZ2AiIYVa3yQJYRUrIoEu5dmuDG/tac2VMLqkY/FzUP+iunQnVgrI2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ape8j5kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA5A606A31C;
	Sun, 29 Nov 2026 21:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ape8j5kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1747F1F00924;
	Sun, 29 Nov 2026 21:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986463;
	bh=tDMtcFnACMcaA8nCCyf4atqQhRw/OLZO7pdZ7pcb+zM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ape8j5kkJijIqf5pglcgVoEaIeKeunezxOWuN+GDOrGxKNoujHt/5dXcySo7Jy7vu
	 aUdTjKgYaQQzDCv9rsigcOzp3jr5/kDM3XUa3HOgO7SD84C2fx3fGL9uSGxEXVoDlD
	 4ELcrpkrHyw8dj4u36P2+gm6Q0Fvj3MVEfIm5YXCRZ9pEq+Xo65WXhDs02//AK8+eC
	 EF8j6hYf8b5CGOVEk3Z/hkUl6YqZFrePg2nwDqOdTsmiXCU34915dB6lHaxiqegj1P
	 YD8ZoB/kAGh39oOyFEZD/5vUkVcLNYHWSZlg9DYJTLXjIM9B7dwyE8nhaavZdEEdw2
	 HYHdBvqLyafBQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:25 +0000
Subject: [PATCH 14/25] iio: magnetometer: tlv493d: fix polling for valid
 data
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
Message-Id: <20261129-messing-fixes3323-v1-14-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1294;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=RPl3Rd9AVoJ73l/caqYZVjoYln8tUkzWNacgGmnyGbY=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPafz+E+N1+CHxr1IAbm6/sApR185Lc9btVf
 VeBBW40sB+JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiAe4EACqYH/cdGbN1EsXBc0smobuqEbFjC+FHuquk7NheKilYxB
 7I0UDJbzjf2Ik0mEwxuDgAlPAtN6dtceWnSLaNqbT1K1GM7UKtTTJrGLDbTI3xag3Xs50jm4tv4
 A3qOiRs9OcfpO/48+bgR8ZGph1ARPw3ySwP+DTxvTUCuu7GTfAlmVbE0QWsjXbfbQc5hwW9QL9g
 +nqt0bWYHIv4H7uFKYst3TGjK6uFNk0i6TJYHbMLKD0cAMneAmokaz7kCNsPRrEMUVjFHd5TS30
 fHIzaUil0x7SapCSJP3XyZyjeINOTTxECTMxrRaRSKavXudjW2RzErMV3RHXf/9aHsVd3x9ZMw0
 sR56o0Opw+RFT4Iro68ZOCK92JENVnIOcIMu2OZ+7oVU/zUrESTPGsM9LhuMlHZ6fDCfhviNOzR
 rRg5nAY22AnFHEIzrtAMoi8lBJpfTjfAkP3wpA4EbnqL68lXikKS220+hGA3gw8D2zhqP2Q8UY9
 Ma1iI6W1zTi2IrxB92nba/HE5BjWGAPPxWAE64mZ9/ZCADDBo5B9MxONM/xeI1qB3gLhoWoGes7
 F6xR9WBot08ZwBtNRC9xT1xARvYsMTTs+bSsOf5vboFyLD2mhDcjAr2/Eb6noDMRcicRRstzfxX
 TpRDIsrrVaddMSwFIdbnC4lwmTop9VS+/9edc/Q==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

i2c_master_recv() returns the number of bytes read on success, not 0.
The read_poll_timeout() exit condition tests err for any non zero
value, so polling stops after the first successful read whether or not
the TLV493D_TEMP_CHANNEL bit indicates that the data is valid.

Only stop early on an error from i2c_master_recv().

Fixes: 106511d280c7 ("iio: magnetometer: add support for Infineon TLV493D 3D Magentic sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/magnetometer/tlv493d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/tlv493d.c b/drivers/iio/magnetometer/tlv493d.c
index 234e3ce63ff7..126b68f6d3f6 100644
--- a/drivers/iio/magnetometer/tlv493d.c
+++ b/drivers/iio/magnetometer/tlv493d.c
@@ -210,7 +210,7 @@ static int tlv493d_get_measurements(struct tlv493d_data *data, s16 *x, s16 *y,
 	 * Poll 3x the time of the sampling time.
 	 */
 	ret = read_poll_timeout(i2c_master_recv, err,
-			err || !FIELD_GET(TLV493D_TEMP_CHANNEL, buff[TLV493D_RD_REG_TEMP]),
+			err < 0 || !FIELD_GET(TLV493D_TEMP_CHANNEL, buff[TLV493D_RD_REG_TEMP]),
 			sleep_us, 3 * sleep_us, false, data->client, buff,
 			ARRAY_SIZE(buff));
 	if (ret) {

-- 
2.56.1

