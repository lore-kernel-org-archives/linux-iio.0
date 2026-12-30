Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619101;
	b=rVEg/gmddX+u0W9Az3pAOOIBC3/u66s6Dr34NMb33x01UljxxmulPuiazCrLszQnjf2j
	 AI7cqcUjXrq83azk7EG7UWQ2Tmh2D9YlJwJBzm3Q7YEmqBUGQMV1CWk0xqSd5I/FDgzne
	 6ok1yesKXhCZL0fmxwoHCGVi3jbMkUJkFay9k9ZPqnNvK+g8kXWk8DLzEkw+A1cAO02Mu
	 VCwlRCtRM8nFPCqcb+S4b8oDmhZc7O8Q6bU6gIQQxpGSAytW2ZWq5atYc8SjGS87Ok08K
	 UPAAlro3yxTCe9ofg6WSX1r7mHIBgJyeMXqnccnsYsjIlq/LI5CsZhMzdNwS9QYdlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
	b=cu4kQTMLtaAtur8MO/4tkvihhbiJaF1BqILdIAChghBHr/WBmd1NPfrEz+yaR6mt4GBa
	 vKMXFfIh2libzrtEuh1gh1z7uIbMlcbGiAizugBaHM/Qe7RsxpBNsNAT4e8sbnQ33bUha
	 Bxh4iPvd9Lgrm1MT7rLFeeqt67+K2WGi6LjTgM+2deM1Y6v+I+1cgh6ZYpfVg1IHXnGMi
	 gUbOcnspKs9SRUPWGK/nEhMkOmb2iJDuCJaacHkBfBeN5ZyEVz89THM82OYrlUeq4BNlz
	 xkCtXJGQCpv89RTHZlFsk+pVuRSrXIm55Gtp8uk9GOIcVaOcGkGiRKqCeE3unVMCvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AC2606A68E
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AC2606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f156ce1844so3991115b3a.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619101; x=1799223901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=OXTkSQ3eBqubSLpC/a3LWLbz2a0o3+N9ym2+hyImMs3qxR3kmJheggJXQMYfr97Hdl
         3lD0t5EOFKAoOwKcDSUCy7QlXUWn0XwozKI/7t9WxJ7h7x6wSSgfvwPb+mMcb1FD41eG
         1krlYz+uJvdAWx90dNloXH+a7hD/f9FyuQ2zTlAI1TRhrn6S3Wcl+zYXBVuBx5fkooZj
         g2ueWvQPwLT9b5Yx9XEuHTAGcrBL7pcP440k5z1jMxWPAF1ioGqd8aX3SK2MMRbzxm3A
         Scbsj2ATTgjo199HtlSHmrtyYkU3Ftjf9NMMdxDYex3TiBY7wCysS1biQZ9uznK5g3bN
         62tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619101; x=1799223901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=rcpC/FPdSs63UIiOqpoLSPH8weIGTiIFP6meAGfHKqctWCv9NZAFojJW0FslVzgpZK
         PhPZvAnIfClGXMI48TggTx/RHCSKPIGmB2bYJEOyoVe4W+oyewU2dUhQUvwkb0mVQ/9l
         mXyvSYkvaRHqblZOBXRW8a2sReHV4vyJQg7VvsKc0CQ6Avgj6myFu01H0ghM1oeb22Wx
         ULMYJELTIFGU+pPqjYLocCH3LQCwsmlwBDPBQEIbZXFiY0Iq1nA8+cUArMXdQ90RI1AG
         Oks49DbNQuR/kkU/B0/1Qtq0tvBT447Hyd/SVPWVBQi2s5cpqgAel4iuLPg7CscQz+bR
         qYFQ==
X-Gm-Message-State: AB4q+uEbROvOon5727ekxrcXlmp2bykwQeAfNPhaZDtexX49dVOONLXr
	J7sa0rvbt1Riit30VpyuJFKfU4gPvA+IlFK43We50im8ndC6QQT/E+jU
X-Gm-Gg: AZFdTZccS0fs9cpwMhT1fWXK2mU0q9WoTM7PLqcBgLyjDfoaydTa3UGbIXrhl1GRFHM
	xxCnLwAlm/PaUGPMaAi/0mTX4g/CGIWU4HGSRLFTJ7bOYcaWQmctCGa0VFInkc6nFDyclAE1lMt
	n1iEg876piqp6JO5pRywEjoPwkguCBg7KHOWexVfYEI1Hi/slev2T2DzKaFE7E+ljSZ8jOZP2mT
	st38F6UARnDHHqkIUwumoSy4Grs0ik2pivNXXd6BS0SEgd6++tcsqpBPgznt+b6BxkDMrZI0jzD
	xdE2WAxFEHNARwrcNcQAnnpuA5mSVnuas1g5BehPz0cgcbSDXrMixsxt1/TowhWCJiyXijTAo/w
	KtBKGkOWrhAXsBhixfOBF6At4JmJrHgwbe58vJRLSRRI12zg5rYsjmwNXGyqPtFltwXK+thrDIO
	lRRAWHUkvu2Nc5wjtM9XszdkhFQEUPDIaPfglnPLzVRPepnC3T7GLd2MmE+dDWipnKfDewpaQq1
	LkkjqaZp9Wew6TSEsPQHHyQTKXkzU5xiGpkKCDki0KUOxvEF1AN9R2iyV1wEXhk8ecKKABWTsUf
	8VJUsXRLIb0vduNv0OtLLGSfuonpY9a4dmQ+6RfxYvRaLJznJ2kssgGgcf4y8grChmgezrNMlG7
	oiWsRQO2Mg3uuNQL/+n+yKw==
X-Received: by 2002:a17:902:da8b:b0:2f7:294a:5eb with SMTP id d9443c01a7336-2f7723da128mr197492675ad.61.1798619100684;
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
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
Subject: [PATCH 09/12] dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:30 +0800
Message-ID: <20261230082334.1664618-10-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins can be configured as open-drain outputs through
the OD bits in INT_EN_1.  Boards using open-drain interrupt lines need to
describe this in the device tree so the driver can configure the pin.
Document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index d044ba06f0ba..fe9db0c4cd8f 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -49,6 +49,12 @@ properties:
         - INT1
         - INT2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin(s) should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

