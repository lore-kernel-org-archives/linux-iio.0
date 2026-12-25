Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201033;
	b=ogFMo1epSiwrnsznfhIqlETdhR3+oJxwM6XYUqjRxWcXZwr4/1OA45i6KH2coQ2Wyztx
	 5VujQeUWYKFKxt4auF0Gr40nRRxq0d4tO+hEkOl9y5Cq/QJsboKFdDrxdKr8vODUiw+Gy
	 zvv1DBjq5aN1BZ6Sh4nWLD+Rk1G8Hr7ov2m+a2AYx50TAEe6bkP0huCT1P0svzs78ZAL/
	 FSc04dELAwfc3ml4B/L/JwsEg0+mN+XedivYg11xaWzV3RGNr7zHxaD4g68AHNcLPqVCa
	 T4zQ7uo3q8gCHHAWfros8dnztl/Hk5wayPfU624KZ1bJuqOM54z2RbgAu6KREOrU5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
	b=2vcimVRI2IyhtbnwUI+j+dhhildgbWYn7RUooVk3wXKbsw5PgLZtn6iuQ5WgdpwNpbmL
	 +2GYTA6P7i/YVZIvFsOGOXYTb68cT2nHlky6onl/RmGDQpvOL37LuVh1cDt4N0Ms8onwI
	 SemKQN/TEG253sWJWmACuE7QlcDiw805MJx4mL+3bpDharVE1T1P6R85TxKr/bp7k04oU
	 UMM2ut23HjhyplptgAGPeVNNryNCNsqtNMENtQIPDyC73uah6pHhLARw5s0CaB6pFg38+
	 TNskHoPGCV619ZKaFpo0qZRQ8II3KMmp9+OAJSqCP4rvmDsvHbJ1Rb6DrDyihlP0b9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoxOEqQI;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DD2606A31F
	for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoxOEqQI
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce4650c0019so265709a12.0
        for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 04:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201033; x=1798805833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
        b=PoxOEqQIjNAKMLONCHm9i9MgoeRIf//X7BoM+WYGdJ7un56LmDGT1L0bqJgbKHl3VA
         XWBKWpd+jhd4uUAYBTCw9QHw7KqGiDPjbPue5VX+/7Wab5Z7ToQC8xF3/lQwe/l6y3Xs
         y5OH+1mjI2L1tlXjqHyQV1bvqEdm3Jy1ToqOzxVukZBUCNNVIuArhGcIkzMftrF11qm/
         1JcnBokcMCxtYjLOq+Nva9F0m2xhYKGVTG9Kb9DT4EFFxnu05r3DvroDROl+zPEHnBTM
         iHyHXCfsstQgShBNTvtwy1Pj33gbm9S9RJwPfI+E7nkFb5Y/IgWyqZtU5I4Uq2hCYvvS
         f1ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201033; x=1798805833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
        b=Kcx4VxSRthFKdHzbAoKdk4YGXwjOamghC5VjcnyQaF5OXVihce0Ii5wJ4sQfaXh0TL
         JUtErNObjAg+Dalk5+DkHn9xCOO40F7yABl2okl1fUe/S7ZAwpEmSPPvcbzNpYV2QiRl
         GUmDHrH6NDv/CCESq52jTY4qNutqYgch4Y1hg1UiAXVenEzWZZ32jlPVCcD3H+HAOnyj
         nrNY6YgCfdQxs3+3OqQv8LwlHkj3upQrpT7O/yLv3FoehofYHbl/sEKVQ0QbxIOlmrwd
         FuJIZaH+L2LuMxGSc35C57YJaFzFT5NcOkpAy1ONHKBik+sU5yLNEJDUnkI1sb7Bktkk
         Ogaw==
X-Forwarded-Encrypted: i=1; AL+hErGn46a+YIlPgF5iGqIndaLTrZAJ7YjbZaC5gmrHJcA5YqMqCP4ujANBgMh2ySywV1uocleQfBREwjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDMnAUMXKLGwkHQSFVommbNiILCOzOA5sx/ecw+bSJ2XtpgV6U
	VepazPPAJ8TXvFrQ8/ssZDUL3NcMgYwsTbmZ2KkIWMnn8m9sF0u1t9Gk
X-Gm-Gg: AZFdTZfO0CpmIzd7H/aDdPh0nJlfMpfppCnvFcN4fdatNXliZz7DsaPYZoPqKQvaoSC
	OHUbLI/M9hkquj4z+rgkHuJfA2yWW+1AYqTDNiUlWUz28T9sy7m+Q/mkOUSYFFd9kNtCaVb7/8Y
	x167XKmf+Ouo7mX4AyQXTeaZurhUtKsRdGpYW+UNIl6yYBMUjIvbGD6g9Jbenv+Glm8l5QIpkac
	1ruLSmVSxPTTS1vMLfjy0QSjIibrI3Ec5jaljHRBdTbH9ZMDjKI4e58E3yWfsYxU+wvngTpjwEw
	VimzDw1rE0v7uaUBEUL0XO8bK5QppDTv+9rRUWGf3PbaGJAnaPrWWzN1Dkyq5Imc1Ps49+mzMXO
	SCSe0SOL1A9NlDrLZiTQf8HNx9zVVM186OBhmLpfUGxU+xLkCSbO8uJmVVNEhFfpq47CQkwYuD9
	u+tOHwKV04BDR5eLngE5tMExM+1ByzJvDuelojELzFd6Rv07n9L1zqMpjrY61bApVBgxtIq8GNH
	HStEO6F0U9ZESwiL24N6tBNFJp5sStlLapUbiSQUNi2TTBYBWCSSao5C3stMEDe5E17hEA0AxoV
	cW+/DLeOK+QmJTGO020N2j0HZ+cf6AXy1YZS2fSSkNMLaKriTpnLXwL+Pr+oypu8nhAKHHBQo1V
	WpVuCbAtVzN5tf6AccP+WtvwmaXx5McjnpNLmc6TOxQ==
X-Received: by 2002:a17:90b:3ecd:b0:3bb:6c5f:bf7c with SMTP id 98e67ed59e1d1-3bbbb443927mr6422781a91.13.1798201032921;
        Fri, 25 Dec 2026 04:17:12 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm32687020a91.6.2026.12.25.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:17:12 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Fri, 25 Dec 2026 20:16:40 +0800
Message-Id: <20261225121641.64137-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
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

The BMI423 shares the same power supplies and interrupt pin
configuration as the BMI323. However, the two devices have
different register layouts and are not register-compatible.

Add a separate compatible string for the BMI423.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
---
 Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
index 7bf8294a8f2e..468c4880313d 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
@@ -17,7 +17,9 @@ description:
 
 properties:
   compatible:
-    const: bosch,bmi323
+    enum:
+      - bosch,bmi323
+      - bosch,bmi423
 
   reg:
     maxItems: 1
-- 
2.34.1

