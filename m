Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=GuD+O2CmxEYrI9noxEFdS3UczkIXZSd3/6aXxjUVu1Vc0LQZoWAJBGcYejod5IvjJMzj
	 SbdYjMzrMJc68/J5zs1jE6IfX+5zXb1dqcNqQDOGeXDuDuu3uYQ5rV+f1jGAaCdKG2OOV
	 qNwDiExp3lBfNo4PkgvC7VVAQ+BsLIkYGn9LF/k0zIUJx7DXnl5IOEfZpMf7K6Vta0sOE
	 PxMKl86qCxfd007qtDTOp6pZAccMp13xXTZJBMuJuUbyQV1hZcwdTrsxtgVoiJvplWOTR
	 KJrck9IE+eOIiT65eGRJcj3V02uX1DCAVgIgX7OWEtvI9I/d9binPz+jvh0FIubahHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=jQxyspf5EY1Gxyh8tTwdfg69uvQiwvLlAcX0oX5FX+dMqzXaVAYMowBTTfZkCW9rwvPr
	 fNmlTE9/bP6jeRdf7bLJwebDsHwIQowSOpl4QJI2cyIAehXQi9e2OYw6W95Tbjy3LpCyf
	 nqMNj1NAbVpw3MyvjX+VmJrk7KU/O2WFJTV8RCKYeYrd59qK0PXCgd1aOUyJy00S5veNW
	 NT+PTSmsne8VNm4OsFXwwPOjC1MbX3EFZ0qff4L4MCmXku/7Z1TAMSQxwFSzR75bpsCWZ
	 f7ADuHdVY8rYDLQ4zLwdmjN7m7EcFiFC3sRsmLqlVyBCjeNhDAudhAtF5Dz4IHBevHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63CA606A68F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63CA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952e8420bdbso1382485a.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=J4YhzvfMuFgrjjRlP1KsNHb+fyF98BVef2gh8vJob71Rxg9N0b4GNVP8rPpZr9eqiv
         n7MictlTZdhGjCaY8+NbqT9GTx5TQN/IZf67iMwAMNQXliybO3MFzN90MjS1Vlx1MeK2
         Kq/fgyCItlOFXWl0/nffBuTyuiv0LL0CG1INM9WS/WfMibhWZIkby9ZAESXZtGKOlWEH
         IPjIaITonQy9ZmkZLfpjqi19pjIQDW43iYHEdLZCD9EXb/03Y/HfK1jcEm4YHOeO23v1
         r+GnbaBIOrXCub74Xtd65b/9iqjwcOTXQfy84pSagy/PWr6Zz59cnpDUXu5dUzhREkpJ
         qhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=wUtQ/AbMefSp41f8+Wq//SwQv8jxsogrDSPUlrj5QTkAmkR8NyoBOCiOHAL0/Hoj2P
         hd1Tt2XbZs6QjN6ji9qNPNZTeJfkiFyEMIrtCqR6qNOECnfpZnRIieh4EsoM+aRn2+NA
         fEoB60YYgpGEaGopGR3nUETD06E5gX64mDHan3eYiwqCXuvwhPYis+l4HsEREp1394BX
         Q/j+ACCqxfg2HoHlVmc//zkUucPx5/aXOSBrwtFUcVCpG6dYUjF60mhzkkKeSnwXmJ/7
         Cytm5OqBqcJKiTipUmWJgGnKjVBwJWJG+Ce97BN0IcvZGBL4t6TTrwJageQx9XO28vSQ
         o5XQ==
X-Forwarded-Encrypted: i=1; AL+hErHW2Kuiwm01mgVghT2aotnQR7BLrBhaIhigConSVbfHgnlsN1S2s1t6o0hcFXvX2NqwyCZrwVInj0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyJ/xIAx0XjplGXDcCdYkHchRV1V3s8xt7XcCvcNji7PU4XUs7
	C2F6sOTt4bN8mK1hPrquSXSP40HbvMUIFrozVsZyP8uLXyUZTCdBl6k4
X-Gm-Gg: AZFdTZcl/wA1LMEp4jil8N6wU1JQVAlrvGDK9A+q8J/L3EKBXn1gh2dQKbHXEk81lJQ
	PEMEhoMztaGWIIRJeK4PxQYOsaTVr6CYNxbQ9Ypjs2Fuextqmzv6z1rVCuSF2moaFAXpNxvCZEc
	H1li6RVdHl4JWv0nnJv6zwlKm9nvQcP9K0K8bIThfyOc8qz8xKiW+EevbA+XZ4QF6FV20gm150H
	s8S4GEPi2NKX6qbvTAAb9876FnV/2IZABKXjYSoDXTmjbNMOUY5Z271hH0ILYK5JfaGe9j9+twl
	FkUgpA7VQv+sigEXAm/5pJAR1XczW1ZxnB0+DAvh/BJeglvBYJTcYWuNuH7t29FRJibLVoB/yoT
	HsEps2XJH7TmkHcMxg0w3uChVr//u/JIu2sl1eSKDBrN3yZzznxSYKTrcgjJvZjP88kcwyxHlRh
	EHP1H7YFPJlAXSnYl7geJA0nhGLWmjPjh42i/DIN4bFJCxu8wyQ5pRbKI4b9OjHCvF5UnxvGQeq
	sNwgWka0lyTpTtrVQLV294N1Vztin1hXaUZpfuOCbpA1J9gL77XH2k15iCXmOW3fC0s3sVE3VY/
	ED3qRxmOEPs7hgpKdbdrMRzVd4muGcR03v/MWqg0DQG2TCNc4VSbj27vNTuOH7hbrUY1mBVdFDm
	u
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

