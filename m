Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020859;
	b=ZX+8ickuFx1xPCcYGYvpbtkc3zPuQTE9r/g6KOFe1zPF7CH+sGxDN7//bvUx1bU81Cwn
	 KEpD3WhA7AuKGgd9sD6khBiLff60gyHCnGUU/1y5Lhjqxl/5vKtvdgtDTMNiD1cynsbcu
	 pROXPUxXXdK+t5bRwJ1KtdAwFsXXdjyoRORT7Qlc7c3XtwV0PFzdgfCILGk4R3oHgTTge
	 ESYmKUscZYNmq8y2lrzuvRS7sFm2cUe3uokUOLe4CJKiN3ubN5hkwJRDyAGiSxQDrUZiO
	 8aM3YhNWjrv5BJ48s2MkssYP7C4oFtP8PHajzDVAQdxgvcak7eg7R8toChrpAX0wAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
	b=ZYRlLbq8Mb788cv2ChkTxcygxUfJeQl0WKobP/or4RZvNbRZOajHF3d4H/Ng0m5cHlN2
	 t66tHDb2O5qbcf5NzR4QfWv3CoWWeWJJECNTVw9oSBEqjZgJYv3QIa0VCUjMJmLuQicB0
	 CQ+Ih1+7pAQ28IupoVJoIOViPAhG37ybARQXrVrGsY6GRB/iKgeWX+24I6Idqh2EK1gfG
	 vcZ2TeaYEvttsJNlR8L2OLe+LMSvC8KW335PQIrIlvdJRGdhCVslm0kPMOXeLDJppS9kz
	 B2yNI1/hu5Ql0uWMrdiAkEVfOuRNb9PEcIxSh6QT5PrSaL1GF8EgV3HdR16K+U7cQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6ZEupzd;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20627606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20627606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6ZEupzd
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-168de2167deso66413c88.1
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020857; x=1797625657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
        b=K6ZEupzdClNGGT6K/7JNFHOEXOj8Et/M9gRvUNODEqh/SPLTKr7Mfeu+Plu8RbmtbS
         Wl/FqQH/s+UzJbJJnRvoSTEr043OfJTTr1F8eZAIxTNsUKjNslEitXWYjoxbmr1NX8yX
         nbyRIUAgIge0UKI9jXPi8qJlT9p7XfN5oJyHF1lHbTCZgcg5udFGWg8xEEG1H9vvhFC6
         xBCLmW3XSPRXit8ygWTcuutb1PDLi23sRCiGDMtgoOIA3HhNOLRJItrYohd8ogCAE/Do
         8ZHp9qyb2M/cy0qzpmO71QYKQAjSatWR1CikQUq5mIMlAb3xvyxiN9BTHtInXQOfAZ78
         FxrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020857; x=1797625657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
        b=I7pm/NcExuItjVIc0+CnyvNr8FGRDxhopGyuqz1pJGxKGM/57kYMHQ6MW2i8/XYLTd
         JaJN65gaEQuv3TfB7FaFSLLSP3QsPuOUt//j39ryXm5I2NZHCXzxf0Jfa4dMIcsj7v7l
         wLsPniF+QHIgVLqAY9/s67jccPtbn3Q+3CJ/9/duPEi3haDrhhe3/h2JxF3if+soEWYv
         35iXFRCeFOOGj6iLfRbLigeBoZydgENEQatuPWpUvSLj0TLh9rtkdDIk7yOEykDCRJqj
         wpTX3J0A59dlgk10qdPwxPKU+VcVnT6ZxjSDMwmsRXaJjAdLtmqjrIVRwIJIubALvVM+
         3QFw==
X-Forwarded-Encrypted: i=1; AL+hErGC5fUWNSaM2gYDH9azLzLYXSVDNELA0nUbzwsbtQVZguYWVqMJhewLv2UU6E5V3SLDTqYqDqQbYZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHRo7UieOa+oyWJvJAAhkJSbxVOMNmyQoWqdgMEXyb95MrKJOV
	Ga55ya68jZhEs3wUazDyxaldbDtRD/utqTsaUHu11bS1RLhXF180aggO
X-Gm-Gg: AZFdTZevHScndlP4XNS8iKhxGhUkCVbxCaJhxd/xXH/LsZIH3MWoFpPkIRARBhKC9qY
	2IuFupC20q/s5jq2kkTQkYhXDAJ1I8n06vMNbU4+islZlUBE6/1+4HQJAUvt7uLfi04sNvj50qY
	hbV0Ukq8S7MMRWE2QiotGoy1YvHHZijQrj81LIyFEoL5qZknr/oFIuKjcFGtxW1FJfBCRSY0Fip
	dV9QyOcKLE3W/5p68QWkh7bW5dhBJuhDPJUvJV4qoPltUpREmpyPMXueIJXmkJM7btX+4QTG5DO
	SBCrjIYzGJJaaXl1Kpsmoua6IZWrQSgMfw/iW55CLfTmKC3uIzXYkYMoDnYEbe9Clov/My2gryD
	T67rNcn5y7HU4QYTOubgd5TVv7aXSNg2CzdzH/+/Altd13vs+koGTu5Ra8A6ReQizYWpC7zZiVN
	ANeH94ZPEUH77WPzB6XP7amR4R14hmPfz1tThLg8ciP8UJKwnupGt3hJzXDGJiF5IpCZ47UQ9EX
	U+FSeqCHap5+AXia7uKFAoNUNG4ck5fNPUNZzd/BOAfz3AhNPEEV5B1Zw66HCbPKo9JU6yDY+M1
	FLOW9BsY1j5VFdFhTGGBhKP6JtXgYtUfktFqoat4tznQTk9xqRfa3a2+kt5M0JxqE1yT8sY2wPA
	YPgU92TVeNLX8xOanv1GPc/P03aNqgtIEi8aP/h08AN1ZcC7+K0BdL0IYbu88D28VINQv+zTC+R
	r5FFIVUgDRVQ==
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr136243eec.2.1797020856946;
        Fri, 11 Dec 2026 12:27:36 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e61c4sm864724eec.2.2026.12.11.12.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:36 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: light: tsl2583: load the defaults before registering
Date: Sat, 12 Dec 2026 01:57:30 +0530
Message-ID: <20261211202731.72090-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tsl2583_probe() enables runtime PM and registers the IIO device before
it loads the default settings. Registering the device resumes its
parent, the I2C client, so the chip is first powered on with the
zeroed settings: tsl2583_chip_init_and_power_on() writes an ALS timing
of 0xff (a 2.7 ms integration) where the default of 100 ms is 0xdb.
Userspace can also read and write the settings in that window.

Load the defaults before enabling runtime PM and registering the
device.

Found by comparing the driver's bus traffic at probe with the settings
it reports.

Tested on Linux 6.8 with the driver bound to a simulated chip, with and
without the fix; not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/light/tsl2583.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/light/tsl2583.c b/drivers/iio/light/tsl2583.c
index 2d041b753..564d75ff2 100644
--- a/drivers/iio/light/tsl2583.c
+++ b/drivers/iio/light/tsl2583.c
@@ -841,6 +841,9 @@ static int tsl2583_probe(struct i2c_client *clientp)
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->name = chip->client->name;
 
+	/* Load up the V2 defaults (these are hard coded defaults for now) */
+	tsl2583_defaults(chip);
+
 	pm_runtime_enable(&clientp->dev);
 	pm_runtime_set_autosuspend_delay(&clientp->dev,
 					 TSL2583_POWER_OFF_DELAY_MS);
@@ -853,9 +856,6 @@ static int tsl2583_probe(struct i2c_client *clientp)
 		return ret;
 	}
 
-	/* Load up the V2 defaults (these are hard coded defaults for now) */
-	tsl2583_defaults(chip);
-
 	dev_info(&clientp->dev, "Light sensor found.\n");
 
 	return 0;
-- 
2.55.0

