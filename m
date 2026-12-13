Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150900;
	b=jDiAm4C4dG1nvaDNN0p0od/DVk8+60WJrk0uNRC2JiE+d3VXMdS0i5VVOWaGLngQLJg1
	 AYKN0DmPZQQRN/lesXJ1PA70flIJ6syUHFO68g6nrTwpr2PS/lq40tbTdx+utTu6Thr7t
	 MemLONyRHDBt6rYxkYXnhcbLqVatIdz2Hz8XTS8EhdxHTctX+JOVOKdyg5VHEOvJZSfHI
	 JFnxpis6i/6X6Fa93jq2hpTAOzHqIKCQ1HuqXhZgwfQhnpvsnQcD3Mi3gnton9VYzGFUd
	 cfjWbrxMLj4joIhxd1E+4Hk3v63SNAVjdqYez9CvztlLUrQY8Jg2i8R9e1/9YMqnXjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150900;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=;
	b=IFSj8Oq/EXv+ETY/09ox98TZ8OicH0TB6Hmjg/leHDv3Nh4gLW6f7OAg1J3m7xauFfRC
	 3feL5SZWH58F5SVWANHlaq5KIVCLxibcIOd6HjZKhAiN8ZOxYlP5rOrE/DPK2Lm9ydlvW
	 AlbbLLvKnZJYVxUrbs7veRbkk5CPteo1gCf8KRIyve2ZCv2x45J6iROsWY8P1xxOaUNMF
	 kzkH0f1expUsdo34kxi05U2f1Sbx8XaIzawcmCKlCa1yiyLtDuQqruUC+F6rwafVgOWHv
	 NVjxHwZ3Sgcc2ecsNrsNS5lzhBMSg7hElP0Ze51qfrxSGKz+YUfmfRUdJXLkHZ8BMHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7k6BTig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC602607E1DB;
	Sun, 13 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7k6BTig
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150900;
	b=nVkp1EVBw9asZSW2fT6Hw5qqHgWMK9t4KzkPqc4QN0KstX/bJ8nHNgnXBGrfniAzyLRH
	 yLGQHFuErHcadC+w57mZXnaEAoSE+SsKR63jhoCIYaXswVYBwhy1I9zsOo51F+myUdVrI
	 82Dg0OQ3EQ56LVmHXySc8aNXNTbTOHJXVls/WHw04251qGKPqEngvaXu2lQ4C7w3lumxb
	 pZr57CZfXpnCBitqZmQiTXGXubv48evJN7VtBXj6PpSf5GIdrhdtykAQgqG9smggd5lIs
	 s+k40MI3hUU/dAxJEoBeFheX2hw/UEpop79LMlQmMhp7r7o+pt4bJZLmM+Armw4uMWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=;
	b=PW6/++thFxVHZrR0f2PxxEk8GQX3BzR0t/7v+NEG7P+56Q1HxTE3HOQhuS1V2ZuTlMud
	 kuYARhZPdqDYfqa0ZecckRSaza6FimeJ4TjfAZtpa7OL6JeLbf7MDatAmo9sZQ1QG0Kh5
	 A3x6up2z6axx/pfInKFb9Yrav9e844WhnTi1hFLD7t6Hbz9waqTcUHMKvaqc8T8Ji2ipj
	 ZX9JhxfLewkiC0QKOpI0K7fqzEDlV6zdCI14/CnpOrWP7AS6OgPsEbFymvEFJSj2PXQSv
	 jH9SO0XryZJ+8oRNcQca62yZys/hRyfwGiZrH8DDZFjfqz3asi0FHGhUXSBkJV6SBaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2D631F01D60;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150900;
	bh=Y1VogwVYwqVWV8QBIhFtXEAQ80oGA7g1ut4QUDAuD+s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q7k6BTig0loTouMpQGgMiu0ylODTNzkFrTZ5iVghUAZ4aZWkd1ZTsc2lpHuygC4uZ
	 edgqw2u+2OnOnni4nqZXt7msDa4u8oisQhypiKrKWvxBoRoAyhCBp0O9foMwWjMJQf
	 h0DN5okpQPqSX8TIOVR3J4Scyqa+5QgWEf2i0TDQbLDBFTkiuVkSnreJppEwdby33i
	 TTQv7gOx+Grg88KZvo+rHvCfZd1F6fJhdn5eZK6gxDD0WDIm4b19CsNoSTNKt+Rh7s
	 NhCpChxtUqxXGyJI/e+3XAZbklhYmG5BNpgfDq4g3tu0PpvlkMhussIPK99mdN/SSR
	 aPcZz3DkUakqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B1945338A;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:54 +0530
Subject: [PATCH 2/6] dt-bindings: soc: mediatek: Add the MT6983 tinysys SCP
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
Message-Id: <20261213-aries-scp-v1-2-c971ecd4f07f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=2867;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=RiQWncVaZtQRzp4ue05IdD/t6ClfjH4Vltd2o1nw/dc=;
 b=tETY1dBF5uEebgxpDX7qEMKRzaasLbTo/jZSRAloxXwzf7ww7pPiQJVZggvFYB1qBDt32SFvQ
 p1lBuYdaslFCCEXiMM1dNB7l0kvnIy8q9goeJdd9uiJisOGXIpckR6z
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The System Companion Processor of the MT6983 (Dimensity 9000) is a
RISC-V core running a "tinysys" firmware installed by the bootloader. It
talks to the AP over mailboxes and shared SRAM, and hosts features such
as the sensor hub, described as child nodes.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../soc/mediatek/mediatek,tinysys-scp.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
new file mode 100644
index 000000000000..9a88aa42eccf
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/mediatek/mediatek,tinysys-scp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek Tinysys system companion processor
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The Tinysys system companion processor runs RISC-V firmware loaded by
+  the bootloader. Linux requests startup through the secure monitor and
+  exchanges messages through a set of mailbox banks.
+
+properties:
+  compatible:
+    enum:
+      - mediatek,mt6983-scp
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    const: core0
+
+  mboxes:
+    minItems: 4
+    maxItems: 5
+
+  clocks:
+    maxItems: 1
+
+  mediatek,infracfg:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Infracfg syscon containing the AP-to-SCP awake request registers.
+
+  sensorhub:
+    type: object
+    description: Sensor Hub 2.0 service running on the SCP
+    properties:
+      compatible:
+        enum:
+          - mediatek,mt6983-scp-sensorhub
+
+      memory-region:
+        maxItems: 1
+        description: Shared DRAM region containing the sensor firmware data rings.
+
+    patternProperties:
+      "^(accel|gyro|magn)-mount-matrix$":
+        $ref: /schemas/types.yaml#/definitions/non-unique-string-array
+        minItems: 9
+        maxItems: 9
+        description: Rotation matrix from the firmware coordinate system to the board.
+
+    required:
+      - compatible
+      - memory-region
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - mboxes
+  - mediatek,infracfg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-scp
+    then:
+      properties:
+        mboxes:
+          minItems: 5
+      required:
+        - clocks
+    else:
+      properties:
+        mboxes:
+          maxItems: 4
+
+additionalProperties: false

-- 
2.56.1


