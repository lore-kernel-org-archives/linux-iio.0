Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881833;
	b=n5odlP5EuNFOcJK2e9iVXS66QCRp3/aN1k63MJt2ZWAHKTfhxN6XkM+RmsXKRfD/6cRZ
	 kXobbi0r1YZPhbsa0uljZrE2VdxkQG+jb+U5RDY9vXHe+8lZj8EaetUnO4fio33wIcLtL
	 RsWDOdhRnKPaMqP1EWv7gJ0y6cMyOR5GSvqlp802qtnEjnmfyRxgg/yEWmcGH0c/zH6wO
	 lstk0CwwB+5p8CmwHAIGZ6IrN+hdVNcHtVaSJzEWpoprE2b/XyJ3eN3eYnn6MyxotBtit
	 nwfDrIz9Zi9oW6a5YkPDl103AODJD2VokbqBn0Uz2zyaT8goZy4q/73ymheq0gHTqdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YzfBWd2P7NGz/Y8Y5Pqusag0hCTSKZUPV3ndLPz4f2o=;
	b=nWCQ7BVGBjbyEBKi9xY/ByUtwgw2LlDULHTzZGc2g2eh1QbFT1/mSHGSyMc00aOJKSmU
	 shBPxxLDJM7U/v4cCLP7Eaa//3fEMdsfyZlLApXUkL46cPiZ5g6Mj9XVsIb/Xa4w0Da5X
	 KJweeYJadvCJuo1W38kwRDsKpAGbP4LKtFMVhc3R0JI+nG4KK3+5old9cVXdtVVtQfmff
	 7ShCesV6ypfIu6avXW14PZqk/c+gfOZdg9ZpgeYoIkbJE/EiErRemllngc9urp4uHGp0I
	 K+Lqta790SuHqbiEWwRhFzO/D25cLoTz+dFZkpy9slHueWA2nUGCT2p4oad0MM8DrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEkH9fq5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B691606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B691606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEkH9fq5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so14872553eec.0
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 01:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798881832; x=1799486632; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YzfBWd2P7NGz/Y8Y5Pqusag0hCTSKZUPV3ndLPz4f2o=;
        b=vEkH9fq5eqVXsqopTQfOUWSN/AthRzYTWVEP/5bGFG/bVEuTxFAfznoEgaslL0J/2l
         0R4YzqpYFkelHdsrZD0QFSI29E3v4ETNJpPHln9I0+3tP32LVOb13ibMS36STOqcJnzZ
         s/ylYie1eItiIekQC6A4fvjbHRF+tdyzIcBkOGRYwozaG9VtoGgIzLg94tk5mKRNqi7c
         3NcQq+hS22txNp1iYuE9dITI+e8ZqU3ocKMC0X89SI8gTtkgZalRh52s7OtziVuC+8VX
         DioSgKsvUVfrt7u6IX2YbbDskG5uzO5UIto3TCvo0BtgWbILJEQ1CrOXlZOKNjXJ681+
         srWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798881832; x=1799486632;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YzfBWd2P7NGz/Y8Y5Pqusag0hCTSKZUPV3ndLPz4f2o=;
        b=at7VUOLmSB8zRvVrxMRm3uLMykPWdA92xWxiCMqASrE8I51hKhaOo5DB/92RnpJvF7
         6kWuIvVMx5+qFcRVBf3vzjW7rW0Ky+tQzDqgImvl996PyV8BwBueCUV4BUObRQGK5k97
         kyNXFC6LHoDLsRO6egp0vnS4BzPLTTkp/kaePV4jMOxtNu8l2EisGcguzs4h9Eqf8cmB
         UYH7Jv5RVaK1q/dNcwPUe54ipRknSIX/bzl1QB523sPDMJx+hGdt7Oe5ck3JvFgUWdnp
         Afx8QmWk4fSLWbekqqcm40DPdRQGA/3YwQSnDnAhrtt+7vgvKSXQIaPqfrPyqlaLWicp
         MlEw==
X-Forwarded-Encrypted: i=1; AL+hErHafk9la1KSd0ajFgCpndBaOi8yN0jBaO9oVn0pdVX5+jd4SXMmBiVcVPG2bpn0LDvZVBDLsmfWLgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0UPmqp4nLDHsOLVieRVtrV8EUZplDAvnN+uR01660cIngrbL6
	+OjHUA4GymQF1WyRp4/AtoaxfyM2o9grrxS76KWY/Iyn+kCYp1m4fjmO
X-Gm-Gg: AZFdTZcc4lvBYidbWl3rt2e8bsPqtKkOokzWWyafVYqO/9uUImhoXBGG4Pf1N2+gVCT
	AvL3X0GNUBD3iJyrtuBTWBcNWkSy7kzg9WR6cAZOt9m116CHSwkQiPaAzurDVN0E2Gj4PafvAHO
	Z2S/HgAfgLwzZl8w0AoJMboXUN7d9A98u+EWLGEIqD3aXXwqrelJlUoWPNmE272j5bPlhE1+h3u
	4Dy63pAJV/JIjmm32TLZeU8bk5JHDyhPJWMo16XN+46kSkPWub9apcbwlm4RvcuhL6YW2Lu30k1
	y4LKFJNUiuJl6QAW5PqDkfMHEJgBEo0qtwVA56MDoPVc/CzqfWXM2w0XDAiJ1hS95crT6rOAbd8
	cKvPROCXiRZ0DHS5uPhlHeIr7e+5Z/NtP0Oj2pNAOScUtJ9c8TqAfRKh+G/fouZ/tx/m6mHm/h1
	n5/1Nnr3bgU3QbQmDZ8dDg80mVdv2vohFgp9q2Kv03rwbuAlirqV5zbf+EwevpBR/smbi8o34Y2
	GyPBUOR02g339xcGV5scjG1nSWvZE2ljZXx3QCtmPD3FcMX7p2wZ0WlLNjOZQSQeh4Iqx2mVzrH
	cPPScC8WfFa3tiJVZN8xeqfn/uVicioMo1Kq+Co9GpERiU1gTud+0knSkRsCtqBoPhg/TfNg5rL
	79qmlCF3f9YmT8bDQli+z
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr45248846eec.4.1798881831983;
        Sat, 02 Jan 2027 01:23:51 -0800 (PST)
Received: from omarchy.local ([43.249.224.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm103661680eec.28.2027.01.02.01.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:23:51 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Sat, 02 Jan 2027 14:53:16 +0530
Subject: [PATCH] iio: imu: adis16480: Fix build failing without
 CONFIG_IIO_ADIS_LIB_BUFFER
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-kconfig-v1-1-83ef92fddb1d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAMBTG8VfRubaaKeRV5IKzsznUaENqeXfD5
 a/+3xchkGcK0GYRPJ0ceHUJRZ4BToOzJFgng5KqloVUYsHVGbaiRCMbTRorqiDVmyfD1/fU9b/
 DMc6E+zuH+34Amb5pW2sAAAA=
X-Change-ID: 20270102-kconfig-3cf08dedc6e6
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Ramona Gradinariu <ramona.gradinariu@analog.com>, linux@analog.com, 
 linux-iio@vger.kernel.org, Vaibhav Chahar <vaibhav.chahar26@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798881827; l=2552;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=8vGnQrSM7pMhESSz8SsreEB+vrQSZJwEcBM7zSsQj0A=;
 b=8MRl1G58mrSqtyRP/paZ5lEa9HCYqBndjdy6bK2UPVYmlSvQ3nRNFvxfTujT3Fe6zIiY7OElD
 cSwauOa6c10BOpTAK1FcKnnatucbO9nABJA0muvwYVLZE+MWCsb6nue
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

When CONFIG_IIO_BUFFER is disabled and so CONFIG_IIO_ADIS_LIB_BUFFER too,
include/linux/iio/imu/adis.h defines adis_update_scan_mode as NULL,
adis16480_update_scan_mode() calls it so, compilation fails with...

  drivers/iio/imu/adis16480.c: In function ‘adis16480_update_scan_mode’:
  include/linux/stddef.h:8:14: error: called object is not a function or function pointer
      8 | #define NULL ((void *)0)
        |              ^
  include/linux/iio/imu/adis.h:617:31: note: in expansion of macro ‘NULL’
    617 | #define adis_update_scan_mode NULL
        |                               ^~~~
  drivers/iio/imu/adis16480.c:1522:16: note: in expansion of macro ‘adis_update_scan_mode’
   1522 |         return adis_update_scan_mode(indio_dev, scan_mask);
        |                ^~~~~~~~~~~~~~~~~~~~~

Wrap adis16480_update_scan_mode(..) and .update_scan_mode with
CONFIG_IIO_ADIS_LIB_BUFFER condition preventing calling NULL macro
when buffer support is disabled.

Fixes: 85b2aeaa2f4c ("iio: adis16480: add support for adis16545/7 families")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
The error was found using allnoconfig with seed file:

CONFIG_I2C=y
CONFIG_SPI=y
CONFIG_SPI_MASTER=y
CONFIG_ACPI=y
CONFIG_GPIOLIB=y
CONFIG_IIO=y
CONFIG_ADIS16480=y

I added it here because i was not sure if we add it in commit message or
not, if not here, please let me know.
---
 drivers/iio/imu/adis16480.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/imu/adis16480.c b/drivers/iio/imu/adis16480.c
index d51786874e..4512478320 100644
--- a/drivers/iio/imu/adis16480.c
+++ b/drivers/iio/imu/adis16480.c
@@ -1497,6 +1497,7 @@ static const unsigned long adis16545_channel_masks[] = {
 	0,
 };
 
+#ifdef CONFIG_IIO_ADIS_LIB_BUFFER
 static int adis16480_update_scan_mode(struct iio_dev *indio_dev,
 				      const unsigned long *scan_mask)
 {
@@ -1521,11 +1522,14 @@ static int adis16480_update_scan_mode(struct iio_dev *indio_dev,
 
 	return adis_update_scan_mode(indio_dev, scan_mask);
 }
+#endif
 
 static const struct iio_info adis16480_info = {
 	.read_raw = &adis16480_read_raw,
 	.write_raw = &adis16480_write_raw,
+#ifdef CONFIG_IIO_ADIS_LIB_BUFFER
 	.update_scan_mode = &adis16480_update_scan_mode,
+#endif
 	.debugfs_reg_access = adis_debugfs_reg_access,
 };
 

---
base-commit: a999f037d999464714494a93d3c784a0b8014c43
change-id: 20270102-kconfig-3cf08dedc6e6

Best regards,
--  
Vaibhav Chahar <vaibhav.chahar26@gmail.com>

