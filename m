Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A88C607D525;
	Sun, 13 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng+QnJNA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150900;
	b=Vv/q9T42B/LdQdcKEn1f0GC/lD6KsDP/V1ihDOTONHT0VcnrD2PrQtDSH+UhUI7ndiIk
	 xsBTWWfMNtpIk+M5xDASGaUkoYgJXq5+nP05uhvy7kKrSedhcwU8jEFlvzkvKelo53lLB
	 Gks8JRwEyItNuOpKqI66fHAGboKUCtloIDAB4qhbT30pibzEIpdnzdvvKBxdKk+vRtHcL
	 qD2LcjcPHTm6dS8A8xfWhdWY3X7LWdUKlg1UrNmEbwKYneA1JngvXgjBRbopiz1l9ng9N
	 h6NKHEuXoZtCQtLY08Gi5CsEjJ92j8V/kSN0Nugl38hapEzD0VpIcI3xoxpTvKXd/yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=py4oT1SgTCwIZmY9nCOx8TrjzZrheRdb+9Jo8bOfSFA=;
	b=BpDfim/8KVyPi0gGYkWqiDRj3tsBqH82UqGSkoJJsvh9xFMsYI1kpFmhE81W5zG6hF8q
	 RRk1m7ifdFZXAxmt6nROjozB2Mvi/BABKilolTz4PwbeRugw0eUP6slZIaJLNyYEs/m4t
	 +a3faeL2xupDdmFEnlhH37A6kJXWeoHnk7nj1OkKspcq3ElnyMyNL+eItrUnYUQxJbRQk
	 hCBnqvfQcPJR41U0vtvVW6rl6Fo+1bJgqIfluPbhCR8Jtt3ps/wCWu2/YfNEIO3TW0Is0
	 xUCW29HSwbHHpdM73kO3SCehmfJtTw4KcoFDgdUHabXEsD6RHiLmngqVzIX9Ck/WdMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 314B71F01577;
	Sun, 13 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150900;
	bh=py4oT1SgTCwIZmY9nCOx8TrjzZrheRdb+9Jo8bOfSFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ng+QnJNAi+IaI1Zp+yLHdt7x+xTOjTUX8kFqdnLTAxHNpjv+iLtE1ifIbeYma3aQe
	 vn6UYx3466OYZsbL6REOmYmMmYf4+Y4lc2Kk35tNYM/Jcjm2sIVTUV36Tn9RFmWFxW
	 GDKm45NFqlGZKpzA/zaZYspOoRYavAvOyQeLB9Pu5KkVSezPL+KZazL2N41QanQodR
	 73kDUK5L5Gqcb66Z/6eu0LlzBQO4BnN26mIdtnPI2ivsSXehNtt7OX+jEFK8sPlWaY
	 KelE09H1VAjCum3EE/U38Pzh3S77EfSMEXIiihw+ekN/wFiDonS0IzduD7s1ExA4G1
	 z8NogtZHv59rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B270F533CC;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:56 +0530
Subject: [PATCH 4/6] dt-bindings: soc: mediatek: Add the MT6983 MCUPM
 timesync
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
Message-Id: <20261213-aries-scp-v1-4-c971ecd4f07f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=1699;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=W1j/gLnUWsfGqteHmxHoJY5GJ6LDypHMp71X/CDLBAM=;
 b=6HLaoSotwyUNdYXhY0WQaH2g90UQlKleX3B0409C+uoTt1v1CGoxy13Z6lcqYkNenFaXZzEct
 s2D1k7yGZmWAmdpVSvHp07R/HFDlfZRTfr95Q1IiDgHOWfCPZveCQg3
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The CPU power management microcontroller (MCUPM) of the MT6983
(Dimensity 9000) needs the kernel timer reference, in a shared SRAM
area, before CPU idle is used.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../mediatek/mediatek,mt6983-mcupm-timesync.yaml   | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml
new file mode 100644
index 000000000000..ea89fba181b8
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml
@@ -0,0 +1,36 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 CPU power management microcontroller timer mailbox
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6983 CPU power management microcontroller uses a dedicated mailbox
+  window to correlate the ARM architectural counter with the host kernel's
+  timer reference. The firmware waits for the first reference during CPU idle
+  initialization.
+
+properties:
+  compatible:
+    const: mediatek,mt6983-mcupm-timesync
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    mcupm@c0afdb0 {
+        compatible = "mediatek,mt6983-mcupm-timesync";
+        reg = <0x0c0afdb0 0x10>;
+    };

-- 
2.56.1


