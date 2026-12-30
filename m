Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619097;
	b=Le+turolkDrSqGlY8DuWHgFAq9e8dJLTfwyNaramqgp46KTECVG4ST3s+gvGKMBq6I8W
	 uBcGVpbA53ImffPKOp2lktwl653h5k2qLH7vGpwrT77RKSa8NTzyd3nBs0loHFT54IM2F
	 RqC0qO5b7E3U/+gSHumTARuvyOdZfWFtx82A5Rno6mvwyqFE+ZbD6JuIE7eJ2FThOu92l
	 O+SfLASuQKPGIcwZTiqDswRC4Vs0xqlXr9LLsOmA2faOMih/nosdx7rW3sbTFyPYm2sdX
	 jf1ki352ZqV9NeeoLWS67utyFH3trebY2TNRP8y+WSi56eZhsJJ6KBLLQbbvHvLbVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
	b=KfjmPutiwfcrvGV91y7lGaauu2mwm3VVm8UnwiftJ3konQ6y/l/a+c97K7W1jU5aCgVY
	 i7uzbHPnZ0FrAdxUsDSJD/Q5AFjTrm78PQfYgbgfdOGPI2DZR/GuYmsZ7T0q7SKOU0tBj
	 D7I7L0GUXxM1KrcZ3QZuzHc6Hbtk/jbnoNG7Bj+kWyXUnEeLsj8Rguk69dDk4x6LaFMFL
	 X7uzG6YTy90rYC9MEAdP2cy5Pe3ACOImCWBGpm9dnEESxyzzwi8nQcMDzE79+EC4pZzk/
	 Ve1NiHa4QZUnwO2bhpBEhHUAw51sRf9jcqJUFZGn2s+xBLiP86qkLycS3rEMRToruVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AA7606A689
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AA7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULSr1kVM
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f776e574d7so67978005ad.2
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619096; x=1799223896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=ULSr1kVMoBj89acKd7Sxg3jqT7K4jyaR/wJ08GAG3Vbbzl9SRlhxfMIlkjWncKLLyC
         Te5Prox7oaGpG709byFlinq3D7Mcs6K5ge5ptglB/s7ySFvF0FycjPYoG1RNvE6sY1cC
         w8MwAGbj4iBzpoyqpjsanlZgrH5Rxeqb20QgVNYcDesBBmjIGGwR18kGFXE6oRSUT1ib
         z2vSsDNFAUGgzIUIHTZON3pagurUJi1q2Z+z9/pCsJ9H0pHDGXUPY1TLFiiX895VIHGp
         unlAolA8aE4odvyCVpmqj8wlfCFs5XHOtkpwmhfFidm4hKaVQ/NbCLL9HIahfrvW7taq
         A1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619096; x=1799223896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzzW8yrKIr3yNICZbq9eJ8ebCYbpyPPmLi0esj1Kems=;
        b=Hcd1ud8tRLlU24pvTgHC86XznkZmj3r8RflrIDxfiTKDe3+zNaGFX5SrGNKEqXub+i
         RPAS9RvZIaVUkQ3N0PvG6PpPB6+LLTUtwlppCS9CxDhdaaVC2UQk2drEB+ERiMZcTTm6
         9n1a6mx5zijKGGMYZRdwRQ1SFiR1mFa9x9k83v95hJH+W7Q35MinDqQbTuhorFx2541Z
         c9Gge2BLv1jnQDdR/dczBhcvDNGBa2ipcOiZ2ycizi4+pkHpmXk2/kIOdUbtz41zyjDy
         zLHhCh83+JGhfeuF8OJjzCt8Ixnr4jjuobQkV6+xn/nsPqtVXVPwIuOHxmCh2gk7W+WT
         XWcg==
X-Gm-Message-State: AB4q+uEL6vXYANrVnJP5xXxU21mQZKD80iUJ4xVWk2vopCWC5AxKm9d8
	pfOfMYfcCzjRu59WYb5SI8paSO2ukoB4A+aSUhO3Ryk0RLW574bPKhRs
X-Gm-Gg: AZFdTZePky8zDSpdJ1XkWy/O8vYWCvBjHp6MV19sN9egj+zMn1MvlwmrPsvrG9yHAhT
	NBG1BXTpX3MuhlCmFvH4jgX1ZmFL3RohwznUPRUtsq+0pY/h5q24Iwx5MYluEkdManVn0n7vpNw
	dm3l0iT88HuqmcYZ62nHGsKM2NVWbE1uIjaNVNzM1rLq3UIa5vmbSY4phyH1Hhahgh9DevTfbaU
	fYg+D13BTMpQTCtS4eH75Ca5Ty7gvsG2mcjk7lEKcDyjp7XB4PkovuZODjPZ3RCSaptH4oz6DHh
	obpV9TZ6sKn7l6nZLjszbKD74N/kZCCaLas05weoegC2eYrgP/KEMORvQWresDydNYacm3yHYg4
	0MIPVt/v2S7TEig5Fcd641oEooxeiKxUpQ1Igw3IOPl3srGHziXJJ3EhUoJii7CLJ9UlOtETUYE
	LH9EDL07xtX5Co5B29FGDcYW74PyF2G6gNN/IXBodwQSgqOqQtH5O3ytroQJWiBpGSIE9QwGjId
	+bMaNBnzxgk/XpOYyWNxzmBDS2+rbz7rfGHeVIOmYP1ohAuE26mYZztaS0W5hUA+cKrcRLpFLpY
	dFtO1TANjLmfQeLeYgxIuXfCA3zZNYsFeEcaysL9FbOy7kJ9DpZEuMc5DxPfZd4VsEiuDgfBpOj
	M+2hd5x6HnMbmzbX4K8IXwQ==
X-Received: by 2002:a17:902:d2c5:b0:2f7:16ab:1256 with SMTP id d9443c01a7336-2f772148a41mr218334965ad.44.1798619095933;
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:55 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 08/12] dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
Date: Wed, 30 Dec 2026 16:23:29 +0800
Message-ID: <20261230082334.1664618-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 routes its interrupt sources to either INT1 or INT2, and
boards may wire either pin.  Without interrupt-names the driver cannot
identify the wired pin when only INT2 is described.

Document interrupt-names with the INT1 and INT2 values so the wired pin
can be selected.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/iio/gyroscope/bosch,bmg160.yaml          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index e298443de933..d044ba06f0ba 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -38,7 +38,16 @@ properties:
     description:
       Should be configured with type IRQ_TYPE_EDGE_RISING or
       IRQ_TYPE_EDGE_FALLING.
-      If two interrupts are provided, expected order is INT1 and INT2.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 2
+    items:
+      enum:
+        - INT1
+        - INT2
 
 required:
   - compatible
-- 
2.56.1

