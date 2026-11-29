Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948156;
	b=kNyDzCiGLZ6Ndz6SSUHk7z7BY0kv6UMd1ikAU0d3jy8umAwAic63Ry87q4T01SU/1QLq
	 LmfrNGIJsynlnxNKMc+ijqlpkoKQ7sFSTLsKJAOXnUt9NVwAGuTrE/bAPE07K0bnsi0Tq
	 ustdDajaer+V0bnhyssnoG148Z3Rjl02d4xoh3/Hc2xV2sQsmkKbkHWTmCqJH62aqT5E1
	 +yHt+ssoyJMuwqLPAuO3xNnd5piU34M7Ycx8SSAENjQt8kEAyRC0uBsuKyVbI8mXpkYO+
	 uu2vrE60NRJVuadDxdAfoge5LhKSmUfRVk9RgAbeNRQ6n5xkkrLAG9Y3lg+xQoSM3ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948156;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6kGltWNivrGdyKwKqUng45L2HKi42o+1vSg/GI+xRjc=;
	b=hJ4Vkdxe6e2mVODc8ONKaMfVLlRU5b0GyDvrybpPUI8AxbZkyfyaP6SDnvJJoc/SAzP4
	 wVEcgLmRn3hdbgOfBXjDNlPxS4Ym55uDCFTQ+IO2RJ3WkC0p/uUTIlK/TqS4M/l4zrMfw
	 52TfM8eyXnX+NsMsLRoYdigtjuuB9qFVIA9uhAjTA7ZiGnjSh5h2Zu6DxAVPIifCb11K+
	 KzVAhPvY9Gx7UJsgeScMOxdWXXiJ8UShBE7U21Iu8P0wtJd4MeCgxmmIe8D2aBRGwzYlR
	 1o9RoFjgspL1VIbu2PgiHOVHPpjudzwxgLzJrjZhmpLK0fa2PATnhSJVtRR9GVOABmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqYnhoOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD495606A31C;
	Sun, 29 Nov 2026 10:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqYnhoOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293F51F00896;
	Sun, 29 Nov 2026 10:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948156;
	bh=6kGltWNivrGdyKwKqUng45L2HKi42o+1vSg/GI+xRjc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kqYnhoOFZph5tNNN/apKDTjTTI3q0uec1crTLONwiCOkRccfXfJ2oH4YgqMwMq4CU
	 hMNTRS5Lc/Y6gmDRQe5jUiethXrkA984nbygVd6k+hja2PKXBKkyHx3SW4GMHtPUGc
	 o+rop/HaC1lxxrViAOQ2A7hOEFLc4/Jp5sIdqw65EJjlFa00c1rKmEvb0JMaLoiGHu
	 Y08UZTLD/Ff9X8UaxhAFHFTltCfi+N43F7qTTMQsMAPMq9k3+L3U8LNxQttuZaDTwF
	 YgiN0+Hd1ZUpGGA9OpyuqBbFAzhvjUGbd39EJcP8mB4HDxipT/T36WFc0FJrrEIcVK
	 odmgQc89s/ErQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: Sam Protsenko <semen.protsenko@linaro.org>, 
 Sam Protsenko <joe.skb7@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261125-exynos850_adc-v2-0-26de1c6f1717@linaro.org>
References: <20261125-exynos850_adc-v2-0-26de1c6f1717@linaro.org>
Subject: Re: (subset) [PATCH v2 0/5] Exynos850 ADC support and soc
 thermistor
Message-Id: <179594815018.59682.5425501804553681124.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:29:10 +0100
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
X-Mailer: b4 0.17-dev


On Wed, 25 Nov 2026 14:23:32 +0000, Alexey Klimov wrote:
> Exynos850 ADC support and soc thermistor
> 
> Hi all,
> 
> This small series adds support for the ADC block found in the Samsung
> Exynos850 SoC and enables the Murata NTC thermistor on the WinLink E850-96
> development board.
> 
> [...]

Applied, thanks!

[4/5] arm64: dts: exynos850: add ADC node
      https://git.kernel.org/krzk/linux/c/1102ea95e82f4ad17cf914d46f3f7e2bdaee1a68
[5/5] arm64: dts: exynos850-e850-96: add soc thermistor node
      https://git.kernel.org/krzk/linux/c/68c4a393036c37619420d77eb17888f68205e1e6

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

