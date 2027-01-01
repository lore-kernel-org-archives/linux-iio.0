Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798798480;
	b=XPa8Ymrydo2aI/I4OYE4WwxpNp0qdPBRjuyJ9AJV+Z0AdhMgLs4c+lWLU2bRyu230wvJ
	 W4P9JgO6MPfAAdFGvc5lsKwge4zoueAOpGM9e0zR95RWiJ+ntI3LJdecnqER1+8+AjIDK
	 da+3KGY7/VIacbtIqCLkp5V7fqFrENqiRkYgxCN0cVjnoN6trp0sGS/D3S/xUXTvwVxrt
	 hp0VZe/SmGysI8xMmVTMc+cImQtyvzdpY1khhCXj/+sCALznim7RstvdE+o0K3VsIpxRZ
	 LVmW+SwB9CkgQb0aXhc+UQEuusVREGxgWF+8el6rm8QgcreB8xlvYG4TVgJuGiUGiCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jC87hc9qluQMxjD04KMbfPzesa3ADoatAtV+b6NZSTo=;
	b=ERR39lX03pyWJMMEyJkjBa9jGTjWBY6QU4sb/frr7zjMLCp4ADHI5DTdRSGpS1M2MkQc
	 yXZG8PQULIijbZGcEwSTAoxTxYrDWvP3yvrFbzhYWr+lrDofY2QE0KSlbWZhWFV8s3a8M
	 lMjycAdz84PqqXk0ewWtiM4540Tw6ENJoYYoBsshMY9UMoEtAyvlNUIu+5P8DQwoWx0h2
	 MwxSRExN0d+wsoRicrrpJd9LlsdllFYqH2s6lADLhvfKAm2RdmgqaryyLP7wTXPO3Gsp0
	 QJBiveUx0f83CohnNFmS/ZLdkg82NDS0hjx3OLsRQhLUpoZMH7gB9jL1tuongKNmKtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHmVOrb1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C3B606A690;
	Fri,  1 Jan 2027 10:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHmVOrb1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798798479;
	b=A9zaJMeHGKiORFLI6hnL4UTxnrthEuOTE/Q+PSqr7vxrcVyLDdZIX147a69qdrned6J8
	 gn1OwmHKpwUg0nf6dw9oUatpEy3+jB6r9gV1X/73HhbRj4Byd1wNmGRLZXKlfMC1TCXWc
	 8VbJsvgNqiGw1r2WvODx3aUb3H5AAQtRTU97DZoKMWfsabtJ5HJLaMaJk7CNmbNA0efTP
	 qDUnqzWysy33jKZ5W3sL7+u2gU2qMgNUpFIdf5C8qoAPhdAG+Q1DSW0SBGUvhAUDv8TC8
	 fAcLSyR21Fhjs/dJDqmUDL2gwAqqJ+8lYmPe2sB6l28nyEowcr850S9de3EW+LUY0kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798798479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jC87hc9qluQMxjD04KMbfPzesa3ADoatAtV+b6NZSTo=;
	b=k9CZHV1XyzrVY58kHdkWQixu2QQEwHMLNiHPy3+BS3ZvJA/rELiV0vyrl+sJI3HY9s9o
	 DMsE0vM7xi56CPNqUaFNxM7x+XzVCalfL382EGn0LojuIc59p8/cJytteuESEtuuHiiyR
	 vKeJneSKjUkA5P6A6vfRMenxI5FwDdzMzrjgu6MVTNv0Io7VThzaEjHmJmpnIjSEjkQT0
	 O7napwBmve9Uz1ncDztAAy0dVQZJ8z8EaFo5HZDueimwoj+5QlKIFTxTtLLnvct4Iq3r8
	 WIdJk9TwH5lOi/TW2fRuNL8v4oDXg+0B8xby3tFNqgg8dpaueVics1kAOLdU38J6Tew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 439371F000D2;
	Fri,  1 Jan 2027 10:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798479;
	bh=jC87hc9qluQMxjD04KMbfPzesa3ADoatAtV+b6NZSTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XHmVOrb1Bk9JzTwOXVN2LPSp2DDFk9ZDZTM4AX6bAAUC9futRCiKgssNM/7BKqEaS
	 RgpPu0zc/g1UotouQJM8tHu8T1SFwyZyZIykKWCTI4F+Kk+BCnUwBzHCf3OknvqdZo
	 mr5mrfMYy30fg5SfeBMlu+fcHA9EHiUwXeWxYvwJ0mPdcMfw8lCNg/BGz08nr2tH/o
	 acLnpApjJN+UofNBJa0VB7UpEPB00ewRW9eKTQMyIiW4l3zMBpo1dqm5J9zB3k+A0r
	 R/6vYtTJh4tEXpKFkokWN0EHDHGtO9eeEaWDpHGJ70nxwHxtwLK7aR7TLS7jL8dH+B
	 oh/HXK04nwQhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE22B5505E;
	Fri,  1 Jan 2027 10:14:38 +0000 (UTC)
From: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Date: Fri, 01 Jan 2027 18:14:25 +0800
Subject: [PATCH 3/3] riscv: dts: canaan: k230: Add SAR ADC node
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
Message-Id: <20270101-k230-adc-v1-v1-3-44bda47fdd35@yosoro.hk>
References: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
In-Reply-To: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
To: Albert Wong <nanami@yosoro.hk>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798798472; l=968;
 i=nanami@yosoro.hk; h=from:subject:message-id;
 bh=PXHi3RMJkfuMuKxLoddXpkbJ753KIKKLhfdkJAagTeM=;
 b=tWlBKqxa4eqgHhWBpnWcXXS5aKKK858O8V+P384fqdTHRjH2BZonZSrHaXAnw61rh/Xa05tZa
 UmlYYUPiO/eAzZDFrwwCSkWhPDiga2NI9aWsJ9/+sju8+pBE25Irk+Q
X-Developer-Key: i=nanami@yosoro.hk; a=ed25519;
 pk=547Q2jsqEWm9bjQGtAn/OBVUeMr6sXvlFoaDP8VMPnc=
X-Endpoint-Received: by B4 Relay for nanami@yosoro.hk/default with
 auth_id=1742
X-Original-From: Albert Wong <nanami@yosoro.hk>
Reply-To: nanami@yosoro.hk
Content-Transfer-Encoding: 7bit

From: Albert Wong <nanami@yosoro.hk>

Add the low-speed SAR ADC node (adc@9140d000) to the Canaan Kendryte
K230 SoC Device Tree.

Signed-off-by: Albert Wong <nanami@yosoro.hk>
---
 arch/riscv/boot/dts/canaan/k230.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/canaan/k230.dtsi b/arch/riscv/boot/dts/canaan/k230.dtsi
index 6dcb628a9..ba82f3c98 100644
--- a/arch/riscv/boot/dts/canaan/k230.dtsi
+++ b/arch/riscv/boot/dts/canaan/k230.dtsi
@@ -163,5 +163,19 @@ uart4: serial@91404000 {
 			resets = <&rst RST_UART4>;
 			status = "disabled";
 		};
+
+		adc: adc@9140d000 {
+			compatible = "canaan,k230-adc";
+			reg = <0x0 0x9140d000 0x0 0x1000>;
+			clocks = <&sysclk K230_LS_ADC_APB_GATE>,
+				 <&sysclk K230_LS_ADC_RATE>;
+			clock-names = "apb", "adc";
+			resets = <&rst RST_ADC_APB>,
+				 <&rst RST_ADC>;
+			reset-names = "apb", "adc";
+			#io-channel-cells = <1>;
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1


