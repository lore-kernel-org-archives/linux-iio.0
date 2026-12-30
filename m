Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619092;
	b=NqCnAIMywGn+oJURH9gRytEoqwN1t/wdD38DfnRfSXysj/HFd2lvVCnNzHzkaSmNIpdY
	 6RvIWOwIDnue6fe6PyQcZNvQIyUVMPdZ2YtStthfXI+TgW6bgg8tR2UH4UzEhGxmWVYEf
	 VZV1JJESKw0TT+kiZABGyJ6M3FHSbuUfoSvUyivXIykCSPHTjz7u9mnfwIXUF62A6JmIJ
	 5/xkefDQA2vbug7g7HcfTrf5QMJN9sbAiWtIF1IbGJBDJUXELjLLnMdLVI71Yf/2H4Mrx
	 wUYi8s3ecWXR6lN1W9ui1KAXLNRIvPvSyUIHZoWfHdSk+bbV8ak7Z0EsDklFpjR/6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
	b=2ltTCDPf1iJ2razBfdgoREH34UzPH6GAKqJBIWCiUw/XoI3ng0mlDQyjVEXLkLRY5PKr
	 97+ySYmasB2XUIaXkDJqt4IzCFrp79dJmCr0psA6GMO43X6FDAYOW6GuRxUOS+k9Le3AG
	 8yjWzaWCxg5rGlL4DI9FFQiYkuLzQIG7iw83o5VlNKlaDnp7vh3I0tXC8B/P4PJeROc5h
	 0+hYA5hOWUhy1wwoFjMqpxNlRFU0f+I8bQRTFgNt1bXNyeqGT3ZA8pmW/2r75GeAXtc2J
	 c6uYaYkIDd2M3SKvlh5d3aph9wLCnuBH+NQ7Y6xX2pEOIKhK/PXWt86p8BbcP9nALTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4635606A683
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 08:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4635606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGT5q+QB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c964faso56021035ad.2
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 00:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619091; x=1799223891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=JGT5q+QBPIyuzbXEGs3h97l4noIVQ+QuUivk4D8BWB38fKApNGAyzlrQv28rTkW70D
         QKsgeQzrmA4bslO7Luei9jlB1HCtbBApwzF+5A4sRhNXOLyQzxFtgUiQOs5thacNMakG
         16lr8stX56Eg9WbT6xMvWpNJvybkhBuRYIsa57ld5v/EpMDnUE4TCjZ/EmoEFd1Fax5M
         P7CLrWU8G8iIgqmqbAXLPx3IoKH+H439nhSgVjUvRhU7UxLGMWjhikjhg4FWPDKX7xou
         hj538TtsiHiq0rUk+HjTmiMDnnSO5/2sA6Ptk7I7eVxqZC8xCI4IPG5PbAHih9LKmo7v
         IE2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619091; x=1799223891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxrysUbxMOh7Vb1K2RiRH6+pTwnDDMl6RBC0drAS3BE=;
        b=P1sZLrLppnAirXf91YiaPk5YRLtr4lVND1Of+FsYyJWeNNOpusSn0lbVpQlRVEUo7X
         KVReqkzeeQYiBCuqy6rE5704k3TaymyqqSQge5fyvtPspyKzHxbxZCPtYC42ewS1nB/d
         L7ZDjU3YdZdPbnnfv5bldPcQF4d6Bl7XvCejJXaWrnDcJZETw7IU6qLZxi5PGd3wzwGF
         hbPPtR4Pdo+qC3BYgEqsrf5KDzFiPDFZdcKMCweNg3aElibyTTgMXpg9ENtArZH0skpN
         TsTm4IUCZxYvhbhT8hiZLCyFktSQLe3518l7E+1NR6U/1BGNZbE1cgcQaFE5AU/REURT
         mywQ==
X-Gm-Message-State: AB4q+uEKKsSyVHuIHvqCW0xa3Wuebenk2bN5X3tYn/Vgbxb6JIfzMN3g
	+d1yrAtzLQhWLg4Eeez8ro2NRkKH54XHDXegmqHeM7XvAXvAD5ZuB36R
X-Gm-Gg: AZFdTZeY/Mp1UuHDxbgpThVl/J7T/s6TUNhYp5LtFrAqv4Ng4W242Uw7CZOpxoSb8VH
	kMpHVmoqreyPqzCI05icdygmRk4yeEsDwJ8qMRNwuo1uptC9GkQoVyuvakctMrF4BmQfW+1RxB/
	L05kRH1R+Z2/7ZiBCSdK7P2f1pHHRBIYazt0Sy112+/N4PL8W51cNXSy6KLZVZ6Bm7XbXmvHVGa
	xiQQc5hJXoHsMRGGZNllypIdZeyNf1YYyD4CH5Omiu7Zl5thGLUHl/b78uAS4fbdSK6Nxn87bH8
	OA5dZ9lDsfSzaGh7cNvt3u1zwjjJW8pZpwOhFZPsNWf7ng/WAIhSkSgmHHhokLXlsOLll0N2mhu
	ZXxrbwpWmxq00Z36kDGqMa4wdYMimCRUGeHmOhahstuv7s0OeaFu4HJd8dhfW16xRdrSdWFUexQ
	jt8QgLR26MDWiz/eUHUF5XOXhfOPdPycipWtYjPW06q+FBcepaanOXGRaNbd/v+1WmzXVYFkwWn
	3B2+R6QZ3xVarNUlhekkSKRbqJ+1ymlCzvPxr+993bIRdwIjT++mMst1R0tLZeGU8JoZXsy4PYU
	5IWwD/vHE5bWPbJo2Bi4Wn1C5JQbX0xdpYS/y70/56N0IwXrt8lymSRjyIrS4E9oLJlTgCjvIRL
	XKBwAVPiTrPp0qypUXsZz9Q==
X-Received: by 2002:a17:903:2284:b0:2f7:653a:5d29 with SMTP id d9443c01a7336-2f77210dd16mr211376485ad.3.1798619091055;
        Wed, 30 Dec 2026 00:24:51 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:50 -0800 (PST)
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
Subject: [PATCH 07/12] dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge interrupts
Date: Wed, 30 Dec 2026 16:23:28 +0800
Message-ID: <20261230082334.1664618-8-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pin polarity is selected by the LVL bits in
INT_EN_1: active high corresponds to a rising edge on the interrupt
controller, and active low corresponds to a falling edge.  The binding
only allowed IRQ_TYPE_EDGE_RISING, so active-low wiring could not be
described.

Update the interrupt description to allow IRQ_TYPE_EDGE_FALLING.

Fixes: 1f22b1319a86 ("dt-bindings:iio:gyro:bosch,bmg180: txt to yaml format conversion.")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index 8e094651381c..e298443de933 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -36,7 +36,8 @@ properties:
     minItems: 1
     maxItems: 2
     description:
-      Should be configured with type IRQ_TYPE_EDGE_RISING.
+      Should be configured with type IRQ_TYPE_EDGE_RISING or
+      IRQ_TYPE_EDGE_FALLING.
       If two interrupts are provided, expected order is INT1 and INT2.
 
 required:
-- 
2.56.1

