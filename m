Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551424;
	b=BpGbMQxBbWpU2OO6Z03KQ0HA0i57HC50LCh7iuasE9zh4xjjlzOJcakQXSdJr7U88DTt
	 ywXV5KWk6AK/VHBUmuahrph0BZKR60Xx+qcXAKQrUDeV99KVAyL+TLNzpZfuSM7fZzpFn
	 vXQvJT71mma1GcCKAjuZOT2kcW1GWsG+DJZGh4rnlutCNyNWBInRfOgxMLQaPzGDofimb
	 tLd8eIplY7ShidtGncKRedWw0kAYtXJokMP2VY7g9+CtjPovSRT6EGqGLm0CDwEJQ7FA0
	 GjDQpA1dqk5sINUSZ25yMgGOWEtKry7cRqfCGc9tF9gHpYQ+zHD2R5qlsCGdy0uverA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k7Kyrmw0AgyiRaq1FzqQ4JPpdmfgpvc1hClpoWEMDZI=;
	b=lbOszFeiD9je8APiUyYiB6bkO9k6+ceshQsknJQCEXcamXoa+vgBkAGg9Q4FqoQpS4zG
	 PGNua2ORNvg4A6xa07eihzEkBgS0dr0vw6fduEd5654nDJuF+MVOJoEZQ4agjZmWYc6vk
	 YWAwEBdZiz9Mib2StKQFfpN6+wbmQSCf+i8JEcch2i/MTJe2wOMNHi9c6oYPwdce88t8m
	 jL6vw1mt7VtEjIVpWmvKHarJJNLON10UTHcTSIptstIK3rEzbnep7jDBEQHUhHPFfPpgD
	 PgbAgNKIfim8ECm9m+TbTL6TKe4YwMkE4kBYRpvPbiERmZN5UJLkm+D/zXlcdalk6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGINdija;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B06E606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B06E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGINdija
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so20451741fa.3
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551423; x=1797156223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k7Kyrmw0AgyiRaq1FzqQ4JPpdmfgpvc1hClpoWEMDZI=;
        b=yGINdijals4F5/1fsplb/r5Kt7xp8xL2dgCOUTRJcNbT8VBrMGaMiKJDgfSaNkH6aP
         ShgZM5lI2/HDY/JZDCSdWhHJQv7ijbtxvy+0gIAAh883N74jqtXp66BxeLFwwfLAKUEq
         6iO7ehzR5hs4smKFGOVttAs5FU9ZMqoKe45W/+nbJSsvqatQq9oRpdBTRLp26QZk5Wy9
         97fKDsUxjdvuYmhuvXNIPNfezMvkNMTlT83q5uMfP5jUgIWkq5Lys0u7Yq7ap+B7TTy3
         Ozz1xlKydTydlK89wwwamIi0HIpqzL83MEbJHqpPXyjy60cglBL7LOi9gjICDpR1bZ4t
         byEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551423; x=1797156223;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7Kyrmw0AgyiRaq1FzqQ4JPpdmfgpvc1hClpoWEMDZI=;
        b=GVW7M7nc6bB4yvLlOKyLMFydTOJYMFfxWTGv6grSG0nB192fgkrN0rNdNFkYsCzLx7
         henbWemajpZXuI5NZvcCGl5yinw/zyzbuiSarkZT5a5VeHRxsZU211euFFZdDWX3DYQW
         6kYJ1dkp/FFAARQ5qoRaf3hlRCWjiV9TCKLjpc2tFvmnRAYaHwRoFt7fSQspUnEzRGT6
         1AKniydH8bF7BtOaKN+cV6V8gPzyXSRo5XvlJbAFK+kd05vqiaT9xNQ9aUH2hbKQeUUm
         fOyjBFY2pmJqm1fDNoFofcDmt52YDQBzDtBF/l1PQi+ggmD1fxryzLad8ILkk+c0nORR
         4f+g==
X-Forwarded-Encrypted: i=1; AL+hErERmmCEBVeTwq7GMmBkiblK1n5iTpoHBi/WbQjmyus0izzYPQVFIBVxFSvWn46kv7MbfN+qYcFZv1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHos7EQIh9io8JOfquullVYN2RI+vy0GdK0Lhx4S+Mzk/JPAtRo
	jJcS4ju04YT0dSvKrv5oZznSHfpTd/FFJbjOhPn3E0zqY965Nicp1b4d
X-Gm-Gg: AZFdTZdLn56cNGYKIsecbeuTbvjRhgLJSRFEuOR9iXMsJFWnBZUQQaVCzvzLZUdE6Mb
	iYTd5zIII0JUQecB3O1tUBctzqE4Ugz1qr1eGegDTImwrFRChfBN6lqtPxf3OiH3FEzvdDJFqBO
	rIj4pt0XCiD7A9hTV9LZUyfSoyHtRNsOb2VLmv47WzQkenSIeDkY0TyJb1CbiD15KARTRKUxtkT
	pFY9mnb6IDRcIz0EV4kwVP9Pz55Td6Jn3hIznoijiuY3DAx/vzTj9+55CSLjdTJX8Jlb+ax/hnk
	xuvNZpjs5X7Kc+m5HGKs7nw09XoqTWI+eSkw1iQR7MtrevkJ3iUfnBD1XLxe5HxE+IbpneP4LDb
	E7GOpIuIqeOei/wWxri6l/Gjzxzu4uuWPw018vqlj1R5IFsOirEbEcRBCBKI9050XNZKG+o2E5j
	J4s8kAjPcEY9MKbCejP3nh4A2SSNIUi5lrkva2JaD/f2X3iuWrbXD+fE40srwWyLbfRn6GvsAoS
	grKg7tcw8y4UCaaEL3qNFt7xEm11SuM6YNysYGR6ewxEfOtTvCKEDq8LxR4JUomrLrk/21AOcQC
	uJOhWolzcMWWjH2HzlvgUsVGKcQUSrZb/FHu16TZFI4c7BW+8nYa4GsxCevCGNJhr1sU2gj7kVu
	HhuIe4UU9HiKTiSBB0g==
X-Received: by 2002:a05:6512:2208:b0:5c0:da4:7806 with SMTP id 2adb3069b0e04-5c38619d8b9mr1873400e87.11.1796551422653;
        Sun, 06 Dec 2026 02:03:42 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:41 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v4 6/7] iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:25 +0200
Message-ID: <20261206100326.45569-7-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/adc/ina2xx-adc.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index c412f5ed46a1..abaa85da9acc 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -895,17 +895,6 @@ static const struct iio_buffer_setup_ops ina2xx_setup_ops = {
 	.predisable = &ina2xx_buffer_disable,
 };
 
-static int ina2xx_debug_reg(struct iio_dev *indio_dev,
-			    unsigned reg, unsigned writeval, unsigned *readval)
-{
-	struct ina2xx_chip_info *chip = iio_priv(indio_dev);
-
-	if (!readval)
-		return regmap_write(chip->regmap, reg, writeval);
-
-	return regmap_read(chip->regmap, reg, readval);
-}
-
 /* Possible integration times for vshunt and vbus */
 static IIO_CONST_ATTR_NAMED(ina219_integration_time_available,
 			    integration_time_available,
@@ -950,14 +939,14 @@ static const struct iio_info ina219_info = {
 	.read_raw = ina2xx_read_raw,
 	.read_avail = ina2xx_read_avail,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static const struct iio_info ina226_info = {
 	.attrs = &ina226_attribute_group,
 	.read_raw = ina2xx_read_raw,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 /* Initialize the configuration and calibration registers. */
-- 
2.43.0

