Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797692762;
	b=UXhul57C1ofkT+89OKUBJD+QJgwlOliiBMQb1GHN7yKKUvXVbQRUr/NeZ6SV8iWU1tQv
	 dgGXDiCadoI2j0ZFckNYUuix5N3cdoW7Ik8ZLdQHLzCZT3UP/25PCcDtm6EbX6hUcnFur
	 mtH2Ij/T4lNIZnIoK7+RaBWyL9L/ZWOsMOrDdRO60RKjLP88OZw+fpfmsmAERcToIXEqF
	 9MaVk0vfpYqHXryk/lCoGK4BIO0vKo8JTM4DJEhgeCRPCbDlg3PTd/qhc77JqsqL+JKco
	 IFjjBcSOlfsLt1m9NWdr6UKYRrta7ycmaIXpg5v5W3ZXN94SkqYcxQSww1/C6KS7YVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692762;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=;
	b=owE9vX7vi+QQ8qL/nazSRfdMzhXIN0OwxKZEKSWKj1U6psQn4NDKPRksd8/9SgXOXj8x
	 oY2uPB+uJGzB1PPU5or2/CRfyEAxi0mGoOsQgNZoors7HooGD4MupyhxtP+rD3GrEfwet
	 bVySP33dSCjC76mZyBbuyYPgihtak7Zw0fIqNjTkw23rFbtGkTiuCNIRvITugpe6BLrTo
	 n/L/G+XD5ZPuQ67uou4IncuNthkAX27UT4Qg7r7VX1Nhyg+Xnjb7axGckHlKYGXFcDULA
	 kZuLfuG0Lhu5UmBxHyr+yZ1XD8gR+nHCSFDcVyIIM80tuS0+IImpzUt7cMPrbywnL/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftk9xILd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B31606A681;
	Sat, 19 Dec 2026 15:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftk9xILd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=qs8eLF1K9MDk3xmWJJfLbPJyDK+jeS8ZNPK6cIqEq+0Sy4v78iuv3zX5WH4q6MqkbFpP
	 el7LJDlDDMKAfLDMZPJNboeKpbAlHV+rbj5n+8pZ2QqiKeQZIADmwo6wgb1AA3/bZGuJy
	 78Xpw3XbHSH6561Vy59V0HdiAFNw0GOlPq505OM0wsIJuqMHrTjwcw4zUKWxLx2FuK1fP
	 qL2pSIMgJH3WtfySoMfeiTkt8+FaDQYGkT4ZKFNPuyMLlESiOyc0SMbjKCy5FnkTcpmTV
	 CSP55yHRW/VE/+2oN8C/aXGvK67ELTielDSHKveOSUdvzSNlYvl6hxkI7Vp85QirMdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=;
	b=qrbNReJ2pH2upkV+bqDGjMkofAc+kJhX+CJ9Vvcek7ytWdsp6aGTGaZy+IB/cQa6+Lni
	 C00DZxw4n1DUseTSbn57wd0rWdO6xXkaodw6PwLtK7jhFfB5wDuU2L+b9hh4Tqdge36Sq
	 eP0CLriHBv/e76RoSSwJ/L5uf8tyb9kGNIwf8CCpc2qN5l9Y+Y0itB21T7YQ6d1YsNpHJ
	 WmJkKBc+L0/YVLBISSxHBvBkJD02ZqFu0NhJrbjAwyEeIwOY6JCVclBy3BCui1jVjw2XE
	 gw1qt3b9hQi3dhKYp974Ob5OX/HaYdYB/aLW3jocSxU7rt9H91jqv9LlfNNxf7DTi1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 210E11F000DA;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ftk9xILdRSCcCRbd0FTNW68oQNVq+o00b8TKNn/QDyvuoMzhpSTBZAY1Tdylm6QTw
	 x/s+V7HlPl2ZlfjFwdkExEJS7oJ+Nb14X6uXrOCXLgjTcu93MRErOTKh4fv4meAq7q
	 Bvj4yDguULhssYsTgG+MW10txqKWggX2mHRL44KvqzROWEUHSxjgOOhFEWZIXqHptL
	 8fMSnPd1f5k79V2gnfSeJhvZpolkUYgElvLVrxyKnsNq278R7psHk5F+56BXIIw0PO
	 BWvlAJCDUcvLkYaUBb1XKe3MT9jd2UPrKGcAs/CJuMAxkDMasJPj2H2p1MhYoBhHox
	 mqhdNhKPVrxVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FF86558FC;
	Sat, 19 Dec 2026 15:05:59 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:04:57 +0200
Subject: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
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
Message-Id: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=1448;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=ZUl33UmBp5XUfyD/O4oqcdi0M4mq20frwNYaJlyaXu4=;
 b=xBetmNRlYqQhzQGMskQeiP5HnwM6qWVHLNVEk3Mbw0AvLdHoHTYvmUxNF0UNBLqztWzXuU1rr
 XjBbX618bUPA748IQ7jUyQjDloP7jtGox8HtsUZAI7sD4a+aFXx4/s+
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

From: Ben Grisdale <bengris32@protonmail.ch>

Document nvmem-cells property that provides calibration data on SoCs
compatible with the mt6765 auxadc.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
[rva333: drop nvmem-cell-names, add nvmem-cells bounds, reword commit]
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml       | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
index 750e1e837fb8..7ca7a8cdce51 100644
--- a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
@@ -60,7 +60,10 @@ properties:
   "#io-channel-cells":
     const: 1
 
-additionalProperties: false
+  nvmem-cells:
+    maxItems: 1
+    description:
+      Phandle to the NVMEM cell containing the AUXADC calibration data.
 
 required:
   - compatible
@@ -69,6 +72,19 @@ required:
   - clock-names
   - "#io-channel-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: mediatek,mt6765-auxadc
+    then:
+      properties:
+        nvmem-cells: false
+
+additionalProperties: false
+
 examples:
   - |
     #include <dt-bindings/clock/mt8183-clk.h>

-- 
2.56.1


