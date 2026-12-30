Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619062;
	b=pPg6nSmN6cGCTKp1qcwmZgPG7/od46L217Q9kdVzVsgVJXUKGwGUln4xxDod7+6BWCDK
	 pyC0ESnY3zqtjB3gECmbEU9PTETayZQkabZxqXaIk0wgjinGVJASofsvvZkGOzSsefQ3z
	 fLtw9wznEObrMJdx4lnsq+4dj/BSUG2hAFfJs2yGIOzAUNRvvtZxg6sK87GK4ulMqca+D
	 OvPG+btDg9+ef8MoNNEh683IrVUfu9/t+nGyi8rlF2nYiyjMlmc8j7jyeC0Sdv3fIqKNu
	 dnxh5XLFxVupQXubWEYjCuVkj6ePFgw2Q6sS7dWJdP5Vy8DK8KCaMoMRoechQNWjK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
	b=1gwF8c4qMyMALU069G4Wknm/cHn79xfvoHBVh1e1zc+b1XuaWqCsJyyjchO88HL15Jm7
	 sqBHmgLg6j9NohjuT4EmpVekw4NAApZzkHbaWhC1VUnVoHryJ8uwqIouVFzXwTursRGFB
	 pbojP2AfAe62S+PeUcmA4j+YMsVf1HIugZFYI9TtkdLzcSzZ61SUaaWkdKJwujTRJYDG+
	 9DAuzVbtIx836/86kWjl8YDJdtpHDBZUlk28WBue7sWQFZ6WufzEdE3/gDtR4lcd6KEV6
	 WjjoM5ib4RjzTCHRwPsZieaq82lj2aRGLt7UUtidbPDtZw1aCdEpA04JI+GXgHmcYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fbX1/8H6";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAA1606A335
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAA1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbX1/8H6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5a104417eso55791035ad.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619061; x=1799223861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=fbX1/8H66Uzhm3XjlxN8gfCcjNLdAa/s1xgKeahlJuV3ZZzEyTG56TveTxeXajXpma
         UCzZTP44RJv+yMkmELCO4gDk2MfZPJGJ5cdvuvE7l+QeQSprn4t5r9LXSFaoFRmIebFf
         B7P6NaNpA+WFoZsKLnXT8UoYrRkLzUDjURmLVwI+ukg6RoTtwUyx80+7QxkRWdjKK7I1
         gBVc99ROX4S/MepNm+JPIuHpcZwziybmJA2NESrculWiSP94yEd8AsdvxeURSSp0ZM3U
         GZAjatYAOhFGdDhMCzx/LasLMsnNLN44SRFSuv+Oq8CdN21b1qz/ZuCsPIcu0cbh1RGm
         eCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619061; x=1799223861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiZUb+9gSaPwDVofYUIfWhSTqoRFYBM/g0lkI9VBdys=;
        b=iZ4vl5ic2dMXu8lH1aspIY/Ne/jOWnPK1m4zZgIpoIIRtCwMhs6RptbJy8X1OE/oy1
         NleJs3Tk0bbx317Cc2DL1u9wwpFSB06phv1slKUKH7asvx3phk5AXVOvXFdL5ysLR0Li
         FmuvZsDmqrLQ6UiRv2FaMSGJ/BBTl+aQUAvNX5UlmKKGd3YWSSL10/AZNdXGg15Uz/BC
         J+ke+ijx2nqD6jqAaduDlZAb3Vj3MwcyypQ4C7KbZR6KQxusufJOpbmAlDl7DxZ0zOmc
         7j+Dw8b8HIcXw77tgsY1s2wuNIiiz90yszx3gdurc8PphQ5EtEPsLrstHyxXOtNHH7bD
         i7hA==
X-Gm-Message-State: AB4q+uEfVFbUJTFhh6FIPv4j3bXWvwY4cZwkunMIwpcIpKbfYolyI3te
	6Ou5w7C+F1fduKgOZ/wWX/BPYxaRQrGeQnmy/47aHj1Iib0FQchHUlIG
X-Gm-Gg: AZFdTZc0d7kw9ogV1lDx4kt3kJf3WzWgPBknIWOrmPHKAmkhHe74NU/sRcdpmHHZ6/O
	4HkyZ2qrStkq17asA0SpSWV2MqG54XVpjB6WCco8YWJLJSoo8CKyatn0TeGhBTXuS9IuqPdUN8S
	CnsBV4ey8kzWLMdcpZLxeBmVvf5lMjeo5q7ahXYGWOKQ9QGAwUvAqyxlVt2AReiLa3dO3bLFDUS
	mC29/ETJTlt2GMwF2vF5OK5Ysez8jVzZdg/AJGknQ1ejQO+UBFhkTOqlVxsI96jgIG8L9GyMY6i
	ubkIH5+xh0h9vg1DBsAWdeN9qpae74XH94Jbnh4aaZuLBhQlx8Nax7//1lR3W+B8+fZENlqTght
	hPyC29G/HIohfWyi7ibshxTzOwkq0lqcOy3KFHWXBE0OpMoq8i+HYqsQujIL45rQZMCaJ2/p/6/
	HWvjL6rlZQ9NCHvHXqBwpXsrRO985+97ZPG6tr17Y6NDZ2IqY1l+1+NLbGVRckm/DXlJq0l8uBQ
	QkR8Va3Yi8QVkpxgG3W3FbZItbCn3mze06FOUDkSJ/qbagFABJNVH+XZZyZUvV2L9pmsNf0WU4E
	d7rX8ehQg22UkhTBL86NsDdBf4Pg/44Tz5U5zeOsR2RlJUK6qROpM0IZa53CixWaFSpf8MG7pUi
	6aadElpKD97sknwMOpqT+RQ==
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr149012945ad.33.1798619060794;
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:20 -0800 (PST)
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
Subject: [PATCH 01/12] dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
Date: Wed, 30 Dec 2026 16:23:22 +0800
Message-ID: <20261230082334.1664618-2-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer sets the interrupt pin polarity via the LVL
bit in INT1_IO_CONF and INT2_IO_CONF.  An active-high output produces a
rising edge on the host side and an active-low output produces a
falling edge, so the interrupt is edge-triggered; the Bosch
BST-MIS-AN006 application note also recommends edge-triggered
interrupts on the host MCU.

The binding described the interrupts as level-triggered and used
IRQ_TYPE_LEVEL_LOW in the example, which does not match the hardware
behavior.  Update the interrupt description and example to
edge-triggered interrupts, and document that without interrupt-names
the first interrupt is assumed to be INT1 and the second INT2.  There
are no in-tree users of this binding.

Fixes: 14aae60174db ("dt-bindings: iio: accel: Add bmi088 accelerometer bindings")
Link: https://www.bosch-sensortec.com/media/boschsensortec/downloads/application_notes_1/bst-mis-an006.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 3cb82576d758..13f6e3a08073 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -32,8 +32,11 @@ properties:
     minItems: 1
     maxItems: 2
     description: |
-      Type should be either IRQ_TYPE_LEVEL_HIGH or IRQ_TYPE_LEVEL_LOW.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       Two configurable interrupt lines exist.
+      Without interrupt-names, the first interrupt is assumed to be INT1
+      and the second (if present) INT2.
 
   interrupt-names:
     description: Specify which interrupt line is in use.
@@ -64,7 +67,7 @@ examples:
         reg = <1>;
         spi-max-frequency = <10000000>;
         interrupt-parent = <&gpio6>;
-        interrupts = <19 IRQ_TYPE_LEVEL_LOW>;
+        interrupts = <19 IRQ_TYPE_EDGE_RISING>;
         interrupt-names = "INT2";
       };
     };
-- 
2.56.1

