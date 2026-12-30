Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624272;
	b=QIhMSvxLgb0V4MEuoSDzZ1uhn+25WZsED1MWg7AtDtKOxdQZ2RcWlzz6EF2UKI4gNGmg
	 tApHqJnAD+0GmwYkUa5iNF6M5x2/6K02U+rRGj2miIHigzQcnBvUzW/cmRDwFJQC9Nw1s
	 yjBFulGvgsCjv+TxUyxj3Zk9S/gcvI+ksqNhEqtHYuFKG+8BEvdZB8aPSBLN0/92Ypoxv
	 ZV+SW4gGqs0ICoVzleZmFKPXysCpXboW/FhvZhN8S3uTGj4m3PSfZMWq4GybRx+5o7sGc
	 FSH4eDQleLaFgFElOKpN+3Vo/mzyUa5+3P4q+gOboN47DXLO7+zlRgT5wfza/yPz9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624272;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=KBaoAd3WbMMXztCo6VxHn0tdoJE5iWzX7kff4vKSbxM=;
	b=jYt3pNBOCPwDWldrNR4VvtKzLC9V85JzTTwSqiJMrgoiJJaHizcWhm+YWHkhSh2dSMFa
	 Lq+pJdGujuIMh5apMc24llIovntMBQp48G6TmG0edG0mbO6PWzbRT+Vpg5dYJ1p6q2uqL
	 tTHUI7st90ZyBNZInZS+b6dA3TC2IR15bNfjJpPxvjXoNOaveq0oiUpr5wVgSk9izopJT
	 HPKMQdl6/zHlyzMcBuxDJ+10sr8qefE0ZUINIpTRK0ySakCKwkRrQJtcpj2+uvW1WANI0
	 nSusG4k04LUXaTsh5Pv8HXpcGE/jopyRmUEpXkiNB7L1V66JClhUP1WI2BZ/+TIHDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=GvYGvKNe;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=nFh+JTXs;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ABF606A684
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ABF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=GvYGvKNe;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=nFh+JTXs
DKIM-Signature: a=rsa-sha256; b=GvYGvKNenu4zCY0o2+Vu+0b7JSCA06OhchxA/rNt1rvZ1480mr60jM214HPZ07HSw4H/moAvXlOuYqp1eiWyYYfsPaJhFWtNiIbkvXDkx0qe005h2xFkaGFS/bK2QBZU6sXRB7Vz9pFuTdNSL1tOVb71wtvTMUDJbamWbcBwEDYI31PlSexL8tqGC0lKGwHUk6zn8Af7skWqpx+ti6R2Iy3lFigupqIKJMk52RqkzJUd0q8z9eFSYK/9/M3IZzlDyYrE72CKb/43b9SVjNt6r0Zzrh+tyDezP8LP6ey1F2hQfY+vqqsXO37cya8LVecCStNMkv0aX5KUXrSEoOXCHA==; s=purelymail1; c=relaxed/simple; d=jakkapong.dev; v=1; bh=CGcRWVS4zxx3ePkc7P8NM0WsqsK5FxvRtIfPKHMd+Hw=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=nFh+JTXssb7qS4AchQvf3IG3gpML2ea3ddDbn/mhGC8y8aXBS7q3aTw9+eH9MCqmcW1dwCrpWWFWRgL+ce+kS9TZyvJELzaJ4VMhVPL1rhJJx5HXwGyey7ahHIxBLirldB4kl2s9ETxfKF/AyWdmp9DVlDESGIVnzAb1Dhqf2dDrcBiTu72PWhEiq335UiZmD++U79GGIGVBENLEJVoP7G/NKMFUinXunL7EO+4dTe6n5PFB1EhBFmdDr9uuFunH0WF4/gx1VwS7ge32puBEYrqarRBc+1wMj7kJTe/Tp6jGrYO3Lg2NucxTK79s1RWgG+KW9xXHXDZIGU6M28fBFg==; s=purelymail1; c=relaxed/simple; d=purelymail.com; v=1; bh=CGcRWVS4zxx3ePkc7P8NM0WsqsK5FxvRtIfPKHMd+Hw=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -2069572735;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 30 Dec 2026 09:50:48 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 0/2] iio: magnetometer: Add Bosch BMM350 driver
Date: Wed, 30 Dec 2026 16:50:33 +0700
Message-ID: <20261230095035.33492-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add a driver for the Bosch BMM350 three-axis magnetometer on I2C, and
add the part to the existing BMC150 magnetometer binding.

Direct reads of X, Y and Z at a fixed 100 Hz with two-sample averaging.
Compensation uses the Bosch SensorAPI v1.10.0 fixed-point arithmetic.

Tested on a Raspberry Pi 4 (5.10, compatibility build of the driver) with
a DFRobot SEN0619: probe, reads, suspend and resume callbacks, remove and
re-probe. For the same raw samples and OTP words the output is identical
to the Bosch SensorAPI, on all three axes. Not tested: current
kernel, DT supplies, I3C.

Changes in v2:
 - Patch 1: add to bosch,bmc150_magn.yaml instead of a new file, and add
   an I3C example (Krzysztof).
 - Patch 2:
   - Renamed masks, ODR table, regmap_bulk_read() for the OTP, no chip
     ID check, no DMA-safe buffer, inlined small read helpers,
     dev_get_drvdata() and pm_sleep_ptr() for PM, SPDX line alone for
     the license (Jonathan).
   - Range check in the Q16 division, length check in the regmap bus
     read (sashiko).
 - PMU_CMD_UPD_OAE is not needed: the ODR and averaging are written once
   at probe, with the chip in suspend mode, and apply when it enters
   normal mode. The command is only for changing them in normal mode.
 - Restoring the configuration after a power loss on resume is left for
   a later patch.

v1: https://lore.kernel.org/r/cover.1797947225.git.me@jakkapong.dev

Jakkapong Saksrisuwan (2):
  dt-bindings: iio: magnetometer: bosch,bmc150: Add BMM350
  iio: magnetometer: Add Bosch BMM350 driver

 .../iio/magnetometer/bosch,bmc150_magn.yaml   |  24 +-
 MAINTAINERS                                   |   5 +
 drivers/iio/magnetometer/Kconfig              |  11 +
 drivers/iio/magnetometer/Makefile             |   1 +
 drivers/iio/magnetometer/bmm350.c             | 902 ++++++++++++++++++
 5 files changed, 942 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/magnetometer/bmm350.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
--=20
2.47.3

