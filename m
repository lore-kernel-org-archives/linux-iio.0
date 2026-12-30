Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619066;
	b=Nk/FJkvpC6F/3lswzJxdRsEAex3sK3O2XhoBSI2xBhNjKCexVuI0NFyoJHvfLVQr7bnT
	 RbTug+8FDA7Nasdykju5kVm4v1EFeeOK/PkHIrIa32tvM8iAVLIzXihnHkmBkB685itBN
	 4lqe0e0JIZzz2K/2lWwc82Bhm0tTGBeWIPK4GznKyhWhm9tM3W1x0TJr6Ij0fCnK4rXfT
	 K20CyVW8gGGKFH6Re4k8ZDLWNmj5NJmmLpnwP4k4LFCq2o+PQ9cLIn7KzFGuP12/2Jb/q
	 cfCI3dT7gk7Et8gtYFTxkdn621m+FPujpGLVcCF3x6ODQh58BoaFbpIvVHFn58CswWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
	b=aqh5HT/PNFI0MyPDS//cTMajN4OzeJDkGaqQ0NVnnsx2MXPt+J5n9aLa5MQPceNonp5Z
	 UghuVQkLbvY0fBAfc1Kf4quNrp6y4S93TjiA2IQgXC4bLa70zq2vuVMnw5MCXGiElF9Wf
	 3CQpSjIEk1UBi94bfdTlYu0mmY7re4sPWo9XNLaYyV4NsQzK3IlQ4yXKYz59MaE12g37U
	 GiIqJbobFy4BV6tW+eBZ7w62em4sz9wVWI5Knimo4IJCsDXMHvUSOh0XSjAYfjZM5RwqA
	 hyu9yE0uRjuwKbNBV0yJn6JbEAytDOaVaYGmDPFXRyM1s1Ft3m1WFLm7fv/Evy+1gZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D74A606A683
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D74A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7656669f6so40466255ad.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619066; x=1799223866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=p6N8Rf2yAGU/6Y0QTycTY0b9x313A0ydJx6mZl94AWr9MS9NdVWll1sXUSepM1rEMv
         qIqpg7TsPgdhOAWCwJ7IqOqi3moeA5XESpHZyvoegKdFr1cgKFqKfgGa0JFGzsomwOCT
         LKgofHmG7q1UtusmPEyI093BZgTwXlA7Jk1FDQBakGRLtBCWratzRKHut6a3fP6IX3n2
         ENE2XinReomQy0gDL0jrniVlXlWVCiRAuTLHfXtSPKnYx+WGk1geAYJRtPO+3XCXvRqD
         ZsW4eil9nnDPpt/zE5IGkJAX5/h7gy/6IXjGdWLzU9ihQfyP9/i2DgA8gIQgq26IOw1J
         I1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619066; x=1799223866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=JSrYfaMOHIN2hYgtBd5UnAoOohy1AnTVLrrDalTY5+VCNgbsRaP2FF4eZaBtwgcrzN
         oZvuvGyOXHZdDAliVwsie/xctpiVD7ZMyaPoXoXE6hg0WusczzULeb260Duntqbhl7bU
         WU0CLQbYp6FwhRpPHCPJeBwSrA7D1d7OSJB2+EodTMajWfWI7Lebc2Xta29fOZWwY4MT
         bI8pL2Wqw3lBSnQ47VLp8811q2JGBWCzJiwIMoro19R/mb9z5bVYKELF6WWWo4V+YLDC
         y2+bRaBhF1zc4+6sZ0SMs8T511BnIftH65RV1K9jJyLnCdQShdyJdnKiWnSupNDyNXVd
         0yYg==
X-Gm-Message-State: AB4q+uH9wBVGivn83aYnsCiYloMCxlgt4jHrynkhJGf7F5/UpqjYTE2/
	4XYnl6k4BB8uDPuwy/tvDWEmFmerTiezaHiTVBSTnOyhi+AOU9qJpCBD
X-Gm-Gg: AZFdTZe6xGl95c2KQiRBFQOKDSV2ufqJhGKwPwKqaPQtf1sEb7VItpZO1cRrf4DaAbM
	6IV+fqR0AWpzXPw0oDmgOygh57ZJFUn/6H7ihJuzffYMx7QK/oGmxOioayIHGupCG2b2CCIFF38
	vXzX+0WU9AUa+UicX+x3vgKehQFlfXSdOZ0geFph5gjhqNXtH/vmNJZb2fQ8sxdy87wMAgSNdMk
	0+oukH8N4P6kz74CpeeOkajDT0yzbK8JogrjqM5Z7k7c7wiqJba3CukCZ+hxZivm1AW3vg4HwOk
	tFz4whUWcly7n3pCoKKipmRGbpWVN3lGB9pOHkqKKhEdB4dd/gnXCFMmQyYepBXVdBYvzYBLSkk
	NOSPuB7nQabu3eUFxHaJstqxn+//xlyt0f7Lf3iid+gBeeLVY5PhGRTN2hjxmPxpU20jq3rJGwW
	d0SGWcwckqUZYLGB23/GECXvnO9x/JdL2HxARqArvSzmt/6Yr0Pf++AL2ha7tyv5mSZkLdX9ehz
	cvPp0+8R4cKUplhXBbB5Jrh1Q23X3LJrXtuACry0xbjMxw3IwMM0P2h4fhz4SaJuxaicg41EPHe
	QqOqI+/oytpBIrmpoS1TyhgI40bHftu8q23CP8pMCVEpYetxyuY87mGdgRbabieIZbt+IhE7Bzc
	LHu+lP3wVsdC/tLKjL7Lg4R0T6culzZQe+q298KwELUM=
X-Received: by 2002:a17:902:d4c3:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f77237ab3dmr205768835ad.24.1798619065874;
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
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
Subject: [PATCH 02/12] dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:23 +0800
Message-ID: <20261230082334.1664618-3-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins can be configured as open-drain
outputs through the OD bits in the INT1/INT2_IO_CONF registers.  Boards
that use open-drain interrupt lines need a way to describe this in the
device tree, so document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 13f6e3a08073..27f950dccf0a 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -47,6 +47,12 @@ properties:
     minItems: 1
     maxItems: 2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

