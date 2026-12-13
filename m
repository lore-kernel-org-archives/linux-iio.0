Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150898;
	b=v95MgHXexKv0peTQOnZlSAltIJ6hUR9WJvKBrD7ERz+5Tg5XzJrinKTlfRRa7zpP2XZN
	 D4upf6FbseKKXYV6P+kxB+pjk/C8nRT2TUA5mWq4+5hWpXabF3Kpe6sMigbS3pcxh5Pkb
	 FbHzpeE1ZM9sC9FuuP+CD7sTW0JtXvgk8OTcDX3AvpjMltQb2CTEpl3b0NQtACuf1GcZu
	 Hw+NziEpR8kWXV0nmJ+Bbzf9KKjWVtYzsqEukqF/aeEWykimELsC2S01f+MguF3ZRHw5j
	 t5Bd0mGQ7bDzXxYRuEnDSjPiatyuqtG//S/HCBbBLG4GxhFZdSQdo36e9tRcEFc6Apw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150898;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=;
	b=om1Hq8sM0k7x8DVeZssLcTlIkfQ1YVeGoVsML2vSEXtXuuhrDJ9/voDN7ZlCd1WqVcZn
	 iWp61pP+TOKtrvb9ZDQrPgTKt/B6qsGmVQYqvBuPa7yga8a2ErkFmW4Yq+9qzigDzghZ2
	 XxO8G4gxoas87y3c6aBwsFpdyKkKMpGHrOlAY2ZixxL8JqiCBMEV7U7mEi12676nUihb7
	 0z43aTbrymFL4ZWUh//mZQd1jdyllnKxtyfd+KZXpZJpjlwocFgwZW7ZMgDptOgcAeRVB
	 N8lCOMJX1RCktt9VJp9DrQFT6HHUjMWGgXofkkpmo2hUkQI1A5wi1TnysW58Z+Gljgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VreQ/NN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C09606F1A9;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VreQ/NN/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150898;
	b=st9+s1beLMqSSF9YqMdOWSi0ubUhwKV6ZkxsXqLWmXnfJiQt6IGlbUhXGkGW5g13ZNc0
	 wQkABLPuSrj4VD00a3PgbzpttO/dq2xhw/9kJaUNO8z7f1FliaCONULaqTm/ztEvrjqbv
	 ORh/SUwUmKOJQ+fqXV4SMo6M2I7gfLSLoeQflAXrT7+cCWgusmz97fpSqGa1KAUmJ4mGc
	 YoXfa9cuW0XgfW12pAkGgfKnGN1i7QKMRtbWM2zVOHOknPEHFruxAcvOyNtRMIMfN6FA9
	 MjqLTPelc8ptR29qmLDw1rDkeQUNfKG66/i33yY8tLF26Rn3kt14U9/7BPfL/TwjdUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=;
	b=LQTjqf2WVPQtQxIh478ZEPupzbAt9M/nYm0GwUEfwBEReL/ybfRp/g91gOPR5RDtiWuc
	 tOvEkTMkMj3kHgs0E9wCsHsn63w8B9EXt+LqmuliYE0F4fqJo8wGTsU4k2Z3UTKFwpwX7
	 EQKRbARVTtiuZoUlTGnkDuB1qA0MJfd6uv7coJjrzW14YfKc5kQH0vWpB9iPgWgnj5NSz
	 iGoZP6JhcdlTYKZjHJ2GOB0AAekKo/2s6U/78H3naSi/hvV/VGcTo7t9eAfvuLB17X2iN
	 FnkCMJQ7aJGTDICKrneJkfeGwh72dAxmtGRZJQjHTbd3MLVhe/zqKg8nlldfHuDjYcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88BE31F01572;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150898;
	bh=3EJ1vf9J3jS14d+tkXpj1q25Amz0FkpqCM+VsDaFL30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VreQ/NN/tSqbgasNkUZvfZQD0iK2NkgPipVr04Btb67hALYo5IIAZfeLgT7jiUjB6
	 lAZwB4eDwBAQ03OljVXCd0MIQwtnW4xu2QOhaL+IgN6YAXRrUxECTciFde0c44fdYt
	 RAqR4ndtxpz+XQvhKYJXzdbeluw0SDV9rV8JEtD+S7KSYlPCuo5nuaiyVsb9onNAPJ
	 DDq9752MMuNls/tyiCdmdUUacMBPTfXbEzpHLsNHq3OeS3ObdhTpTESP9bVFBGTosG
	 /hCO2YZ3wy8hO1pAH/r+brScxZmz9GJQjUybs2p0+yRa8h+yPvYJauRKi79Qo10J8o
	 Q3gXai5G9ccyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18ECA53396;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:53 +0530
Subject: [PATCH 1/6] dt-bindings: mailbox: mediatek,mt8196-vcp-mbox: Add
 MT6983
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
Message-Id: <20261213-aries-scp-v1-1-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
In-Reply-To: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <Jjian.Zhou@mediatek.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=1391;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=7/25fpu641KzlgGBOsYcnLMblBaRK4Rs6V54sHOqZIc=;
 b=vPGGY+qZEIedOu+K5dkPQ+bmm1dRQG4fKaQMllInywlTTEgZc/KdaITqqr2fED/eLfG5C0E2j
 mz7nkVFnSHXCWxB61R6oX0k+TnuRM135lfbYB17UiFZgmfcO+cNC2lq
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has the same mailbox as the MT8196 VCP in
front of its SCP and its VCP. Add both, with the MT8196 fallback.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
index 7b1c5165e64e..c6b358397c27 100644
--- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-vcp-mbox.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mailbox/mediatek,mt8196-vcp-mbox.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: MediaTek Video Companion Processor (VCP) mailbox
+title: MediaTek SCP and VCP mailbox
 
 maintainers:
   - Jjian Zhou <Jjian.Zhou@mediatek.com>
@@ -16,8 +16,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - mediatek,mt8196-vcp-mbox
+    oneOf:
+      - items:
+          - enum:
+              - mediatek,mt6983-scp-mbox
+              - mediatek,mt6983-vcp-mbox
+          - const: mediatek,mt8196-vcp-mbox
+      - const: mediatek,mt8196-vcp-mbox
 
   reg:
     maxItems: 1

-- 
2.56.1


