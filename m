Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401373;
	b=oYDiWieHPvxwR9gK65blxDK6uaPvkIYSNVv0Q9tCMJGDwxPSrBVtCabOG5tB0cq3u97i
	 b2TUz2L7xR9sGWc4x1SxT+/QeX5/4TmDxTNSsEQCUiECQMCtqbFcXXe9qmnhMiurE4qUD
	 aNc9Yjgbn9RPE+/DTicb1FGsqM3EfxgJMp/lE/8hn9sxjRMD5Mkor/7CaSlVHaEiRRxWe
	 jhjb7P1CwlNkQ36ehEnolEoe7jxuVhjwzAtp/o0NK+mdv8Kz/CRsSOOAZsTnSLPNI4u2o
	 UusLSwEHjjF1ntXHjX6OxX+JuZC+OVg61CjwvsbZwxrJPq+PGL7fqKJwiUZL6/mrqog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiCAusAPU2wWd+5wprcLW6v/yvSFG3VrLLlyu21TVEY=;
	b=oqk8QwcAwCyuAeXzVNutuu4TrAh4oVd/ldN1uSFr7pP3lveEn10Mni/CHwitucYXt5Mh
	 GBNFuf+j7WOXX/oA7M+w5BPKgNyaAvHt0ViCV0ivVycvxPkNsT7Z1vbAVUPlsEZCiDwtr
	 b1pEcmb+B2+G2boDQT2MdqHykPF1xlokcobD5e+8mNNaddBVHQ4Y6P3Q9sqz7bihY6Swt
	 NuTEJ36L5/IEQlhwjDf2yRn5ALYv6t7poBj7m9H53tTZf5UmLA3RU+zPE6Reho07Iqw+l
	 iSOcsrcnINPZ4Nxr2vjNKVhETcZFXyOE/IY4vkEe5snyTonPtfV6VryhsCQgkiDcFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhs0uF+d;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96CC606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhs0uF+d
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so1490593c88.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401372; x=1797006172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiCAusAPU2wWd+5wprcLW6v/yvSFG3VrLLlyu21TVEY=;
        b=lhs0uF+dHQPQgXAJ+GrXiwX/sRSjEQzNxcYqASmRFa9vm2bnNzQFXjaTu6XV30UWtm
         u4YbaJh55pAMQiaB+OCaw87NQ/X7yGyE3SwD4lP8tDQSJ/J69cU1bKcjRhrkIFn8rIhC
         i2w1JaKKdeQ++HeiMNb7GR52Z4qnK2kNlDOQp2+sDvCbeD6J0aoJrUnmSpXH1d+eewOY
         c3rqzw1QpKbm7J1S+tM9oZQv1RN26xXS5foNViksjSeQsU4MuB7ObBA7g/2beyUvCgyC
         9z+HB+bYAkTSNSYazB2UyfGzV++aRIiT/CIyWK04q3JB18Tt85AOMDLkoZK1fL1lmyaX
         aI0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401372; x=1797006172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiCAusAPU2wWd+5wprcLW6v/yvSFG3VrLLlyu21TVEY=;
        b=LVHXIkTopLIYin5zpfkkiV2yZreEUzcJuGl2WRFP1BqCGU20Bb1dJncGwR8mENbIiJ
         KRJmgC4hmQVywpb0SDHBSa4O5OSDS/b2dywIzb6pIbApQwBKwOcRaFkJAl/KwkbYBJ8X
         WqmZFqdN1bPhKdh9xbFTNmf2Sbte0y6PgUW7J3hUIKCIUOweYqKGW39OK1fQTbiliNmC
         uGa2eNOe/oZPxbUpPdzKlsL0NxPnf15vNMVRH/8Mh09qoe+KkXFeoCNYBmRF4NdlgW/2
         AeBI6kejpQDhR+yBCt8Nje61RT5+9SGQHzfZ38U5pw6OzOvgix1HHQhqOyrMw/FPxeLJ
         WA/Q==
X-Forwarded-Encrypted: i=1; AL+hErFDyQq74TsoZ/fIxwmqfgp0HxNs/Psu2+5IKoS1/GltJIyH2oVPEjxclxG0fF74VYD5lhiNEIv33tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGljfenSKKWPaugVGP2vGELQbzLTMt5Hkh/trnfvk1GqazhTZLJ
	f0Lc876gYClgKDl07YRfnslhKt7HmyijxJm8ND8SO9nRHprfk+RybeYS
X-Gm-Gg: AZFdTZfL2N1YInj2cV7Mc6tULrgQOv7PBmC2zr4AAbI6i3aERqCgV5ZQWhLxoRd0f+U
	RFl56+SmdYlB4xc6lQX4uKWwvx+6PQWnvxsS8Gw/JWDxN8NKUFl+SoaLapmhhaBplQusMcjZMdQ
	x15iHwtAACW/J1pLGuiaBZl97WBRjCl576Kqmi7qj3dZDsd0B55ZMoX/gGNNVqnG338qDkJc/bR
	UKIoGAlYjPPAzXXIj/FBzik2V4V/M7hQqWVzI8Au0NwF3TQgjbk/qjiV61DBucu48i0hAV27CNQ
	cXFpb8wuqMwP80nmo80eTOu/gzizNOdIJ89bS4X1pM1YzKelXvB/h3e78oHSyMu8ntc6auIkC5I
	Sbch4VOy69yju0zyyji4WMrztUGyYLQP8M9QdBhaqsEhLppCY6fl3izjZI1H5ZplUtPna9gUfyh
	JkOJgJlCgESNfNztXeHuphcOi0nyOF599NAwN89gPmTRSo9oh7R62tE3EAJNUC0yTcOY3wdO9Dk
	jey59HrxFBLZwn6cKQjdxph8uumGeLOX69Cnu7y9YNgvXyPYgWfIYCInzJzWiZw05wcMoCisXl0
	fySegayfB/b1toIgPjLtnDzV10bBEIF0R5Vpm4Eb2Cp887Wb8M+vqWyNSYue9MJIcbQH2jZIuVU
	jDhmYLAzD5yryAM5IWrPHzaSWg5SMQOSCDdyNDG+x1lwdAKl5eh+uAk1EsCm5gNKJDADhkN+ovx
	o+cLnP+/StmGT6AA7bAIGzkMK37coqL18QyERf0ZvU6g==
X-Received: by 2002:a05:7300:ce11:b0:386:a3fe:44de with SMTP id 5a478bee46e88-3875219f969mr2201945eec.28.1796401371579;
        Fri, 04 Dec 2026 08:22:51 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:51 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 4/6] iio: proximity: sx9360: fix hardware gain encoding
Date: Fri,  4 Dec 2026 21:52:17 +0530
Message-ID: <20261204162221.923093-5-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

The sx9360 PROX_CTRL0 gain handling was copied from the original sx9324
driver and has the same bug that commit 108e4d4de2b5
("iio:proximity:sx9324: Fix hardware gain read/write") fixed there:

  - The gain field holds ilog2(<gain>) + 1, with 0 reserved, so a gain
    of 1 is 0x1 and a gain of 8 is 0x4. read_gain() and write_gain()
    use ilog2(<gain>) instead, so every gain is off by one: writing 1
    programs the reserved code 0 and writing 8 programs a gain of 4.
  - SX9360_REG_PROX_CTRL0_GAIN_1 is 0x80, which sets the reserved bit 7
    and leaves the gain field at the reserved code 0, instead of
    0x1 << 3.

Semtech's own SX9360 driver (shipped in Samsung Galaxy kernels) [1] decodes
the field the same way, codes 1..4 as x1..x8 and 0, 5..7 as reserved,
and programs 0x09 (gain x1, bit 7 clear) into both PROX_CTRL0
registers.

Use the same encoding as sx9324: add one when writing, subtract one
when reading, return -EINVAL for the reserved codes on read, and build
the default with FIELD_PREP_CONST(). SX9360_REG_PROX_CTRL0_GAIN_8 used
by the range check in write_gain() becomes 0x4 accordingly.

Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Link: https://github.com/TeamWin/android_kernel_samsung_d2q/blob/master/drivers/sensors/sx9360.c [1]
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..1fe34b52896a 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -67,8 +67,9 @@
 #define SX9360_REG_PROX_CTRL0_PHR	0x40
 #define SX9360_REG_PROX_CTRL0_PHM	0x41
 #define SX9360_REG_PROX_CTRL0_GAIN_MASK	GENMASK(5, 3)
-#define SX9360_REG_PROX_CTRL0_GAIN_1		0x80
-#define SX9360_REG_PROX_CTRL0_GAIN_8		0x3
+#define SX9360_REG_PROX_CTRL0_GAIN_RSVD		0x0
+#define SX9360_REG_PROX_CTRL0_GAIN_1		0x1
+#define SX9360_REG_PROX_CTRL0_GAIN_8		0x4
 #define SX9360_REG_PROX_CTRL0_RAWFILT_MASK	GENMASK(2, 0)
 #define SX9360_REG_PROX_CTRL0_RAWFILT_1P50	0x01
 #define SX9360_REG_PROX_CTRL1		0x42
@@ -289,7 +290,12 @@ static int sx9360_read_gain(struct sx_common_data *data,
 	if (ret)
 		return ret;
 
-	*val = 1 << FIELD_GET(SX9360_REG_PROX_CTRL0_GAIN_MASK, regval);
+	regval = FIELD_GET(SX9360_REG_PROX_CTRL0_GAIN_MASK, regval);
+	if (regval == SX9360_REG_PROX_CTRL0_GAIN_RSVD ||
+	    regval > SX9360_REG_PROX_CTRL0_GAIN_8)
+		return -EINVAL;
+
+	*val = BIT(regval - 1);
 
 	return IIO_VAL_INT;
 }
@@ -626,7 +632,7 @@ static int sx9360_write_gain(struct sx_common_data *data,
 	if (val <= 0)
 		return -ERANGE;
 
-	gain = ilog2(val);
+	gain = ilog2(val) + 1;
 	if (gain > SX9360_REG_PROX_CTRL0_GAIN_8)
 		return -ERANGE;
 
@@ -677,9 +683,11 @@ static const struct sx_common_reg_default sx9360_default_regs[] = {
 	{ SX9360_REG_AFE_PARAM1_PHM, SX9360_REG_AFE_PARAM1_AGAIN_PHM_6PF |
 		SX9360_REG_AFE_PARAM1_FREQ_83_33HZ, "afe_param1_phm" },
 
-	{ SX9360_REG_PROX_CTRL0_PHR, SX9360_REG_PROX_CTRL0_GAIN_1 |
+	{ SX9360_REG_PROX_CTRL0_PHR,
+		FIELD_PREP_CONST(SX9360_REG_PROX_CTRL0_GAIN_MASK, SX9360_REG_PROX_CTRL0_GAIN_1) |
 		SX9360_REG_PROX_CTRL0_RAWFILT_1P50, "prox_ctrl0_phr" },
-	{ SX9360_REG_PROX_CTRL0_PHM, SX9360_REG_PROX_CTRL0_GAIN_1 |
+	{ SX9360_REG_PROX_CTRL0_PHM,
+		FIELD_PREP_CONST(SX9360_REG_PROX_CTRL0_GAIN_MASK, SX9360_REG_PROX_CTRL0_GAIN_1) |
 		SX9360_REG_PROX_CTRL0_RAWFILT_1P50, "prox_ctrl0_phm" },
 	{ SX9360_REG_PROX_CTRL1, SX9360_REG_PROX_CTRL1_AVGNEG_THRESH_16K, "prox_ctrl1" },
 	{ SX9360_REG_PROX_CTRL2, SX9360_REG_PROX_CTRL2_AVGDEB_2SAMPLES |
-- 
2.53.0

