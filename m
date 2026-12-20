Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743162;
	b=splbQuwKrDgVhft1p63f6qQWbdQTYAd3l0qIyvUeVs0oLo7Gi9sszzPwHX9L/evw+ZLC
	 S2MvWqgDpQbm3+weuQzsv/0mmes0Ce8a6uV+//h0pRTvK1/RNer5ZgUGKfVGT/dFK6ZFz
	 BDp90hoR6j4oGVVHAz6KICNtHyVWKIUZSHKhLpc3uJ0E+ADMbnCPxT4YqxT5a7dSsEa7c
	 YaZGwelcPi+X11vcQ0WrV/KSq21JcBw0D7GCE9XcP8QMX6bMVspu3bo5I0wOpAxa9TFI2
	 jgRv/MNoT9sCrOwX4Z6xwI0bt8LOpOgSzLrjbqb4h5JuztN9e3VIAAASS0uuD+pchsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=5PivUk7pSEqIGkVhCBJq5nUiGBdH5vzulugdbopLPNaNST8OP9MaGEzP6WtG87h3kuWu
	 AyDQojWmfWmkMiW0Nz7PybUWrf9wlqO6hZAJ5fasnVML3I+Cu9rPBmXd3XHRFb7xXGq+O
	 hyyj8m1BqreHqb/ICcFZ69tFMm4lk7MS/ZyzPUaSWQ0WIChpJY/EfuPBs+x0ib5aAU1s6
	 Vjtc9EkN0jGVLvt0rCD+1pMdgsEIO2rtsjVvaHAh6GogvHoraJworhNM3/jnZGdh5EKzI
	 jvTcXTkluXH/dMJWAIMsxdSjG7q3wdWsZzwJPoQ0ZzZMLHhw6jPGdnXfLCDmTZba7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/K3lrb7";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12EE606A333
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 05:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/K3lrb7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso18175165ad.3
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 21:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743161; x=1798347961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=K/K3lrb7ZbqMajQLxDbYPqrJ/tpriXAxereehEkm1g84t0zsJhiZSO7593VkUsS7Zf
         DantRqRJ440v+km27j1/28SZbynOB06Hvirde3LyEn31WDEk403A49qLbmgCYZr1kYiK
         32NEd6Qk8WzzWJbOQDAY4C4Yfx/5LP8cAP8f6cG5tN0U5NF7q3ZQmRzDK8G9lzPNo4II
         BJ0NBbKaO9uN25atq+U7cqz2RFRtRsf+BDLOZ+lniBX400n3K+uZYnDO881SD45kC0sE
         59gNlUuIvLMi5r+FOuYytv5OJSVroKkA5OGN3Yw7RiWy6y2Fzj+D2IaAsYfmRoYKky2u
         pBZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743161; x=1798347961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=hLNjTo4hewgMcdvBKvdz507Q4nkG7LJm7rA3+O1CTj2hwiX747f3Q8WKqoDDYRNhOQ
         2DrAN6dApj7VeG+bff7bfIGSBSVrJcYemHzxASrVLtrPVvIeR4S/pni/qQDc+Yi3dR5m
         Q8BvifHP6PNzf6C90aWLbwC2UUGFBku++S1B3KCa1TE6NGe0VpvkLCau5F7/dvvoTg8g
         SrnwhGdUIIAegQ6oq0tgc0Z3z86fSa/m5HsGpf8k7cQ5Sb06K6tHpsauCnqcnd81xp0c
         ssXeqyLjthX49O+iP0QVOlDWV/BqtnnZ+PkfeVDJZkXIF8oLYX0l4snFzX88Cit9uUKc
         Jm1A==
X-Forwarded-Encrypted: i=1; AL+hErGoTfvtsya9r1lmCWWy9oGoAH0WjSxcFQNcZ1VQIdg7eZkiarrxADT4TKu0Kqx35wM5nkg5D7wKwRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH38drCFECeosoGReRUoJyItgscLzQJIKTgU97WteHiFGFClNaN
	TzrjkRD2n615bG4eS9bRiDFxiHcDoakhv0wK54vUqdBCkiKGd2lztwMRE5qwyiNIhzbeHg==
X-Gm-Gg: AZFdTZfR9Ul/9C3SbnE/gFtH8g3TO0HPl/Cf6dYTJzCuTAwfmmMRCreRv5IpY6N0FZV
	sgqjn8ADJ2Y4fNBoNOEdzxB+1RCO25tlvNHM9nLaHJXPZmY4qQ7GeDvV5Lbl9KfkyBYwmHu5jVe
	21UGekHNNR8IPTqw+elDgPIe5zzCU/roKi+/OiivOby1ViIzXwUHcXhN6HnU/2Ip5eiRCa1sa2z
	6mFv+lQmQWFNv1suk2vGJMMS1n8n1rXW6X69P7OkGZSpkMBrR6HSErIDnd0QPyoWYn2FYIeCmR1
	7Gh6U/V7piZ0M8QaEo5d/eiFS3Ce2sbmo7RFlvHyOvZFIMEyaGxiUfP7AsnkSqFfF4YkwVVJUxw
	XPlk7BSodAVbYhE4JXxzM1bEwqfJ3CAY9Y/vPeFTktc205Nc+NB0u4Ho4nnC8fDoyvPk1IhvNs+
	iNqewsW9XHxmzYX1Vix0vgy2g6NeZRLLL4cDulIDTvWW7LgAJYJkIlWisZGnpGOQX1Z8pOiO5Zf
	JgFXvE8gXbRa6oVCUbvOezwOQsGSCX/++jVz8QRwy3Yi+lmoJaLHL5GDET8CvkQjR3tplPib2VT
	he9eGBWR7SARwRCHeoM01XhfCEHR2H/SIDFIGpCbxP0R735PCkukjtSMzs7WcsHN07wsL35vTBb
	fdKW93WL9gst4Ag==
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr11416285ad.44.1797743160983;
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:97bb:12c1:1453:27a7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm1635655ad.40.2026.12.19.21.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:35:39 +0530
Subject: [PATCH v4 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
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
Message-Id: <20261220-tle493d-v4-1-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
In-Reply-To: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797743149; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=h3t5aSc9ZxsEe9L0TgPz1TGc6806FSyNxL2L0/a73pclvtDxSeESdVAMN0PfCn4Zl1Pio0e4W
 PEp8LqrS+XgCY7ms9Y3V1WUkRUF9L1EMo1aEfM5Lwj/p8hFmiEHBb93
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

