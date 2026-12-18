Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572220;
	b=5Z/+2/0WLyJQXG97UFhO1/dAKu0WbY/PTIwcATZM1zj+chUJ9DvkZY0HpNlLs/YUaGkz
	 Xxg7B/j1a2WVZiQCooKky4PKV0FapzXik4/o7CskcQK77kvUhbMcTSdLAFsw5SERVUFuK
	 RcsYX7Es327DEMFK86GFBz7FvHtwL52blc0SdulhLTJAbTJ4HehVpxJtNOVroGp8CKMOV
	 L7w80kNEzQ54gZazCBUD46gz4Yngcky5Q4oz8DvHFR0ByyHULL2qYh4EsmvmKSo6rUT2s
	 DZCksiaCfxuCZyDklUTZMWChnYL3sEJjlzJkQnE7a1mHWP5WQRr503m4W/ip2wtgkrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572220;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Tn3dkyutsnCGxsCQmRBCrzoPYbJSSF3zIhcEyWXjLZg=;
	b=RcQA2REaHXswxKTNb7Te4THOxl1Q+004qWAuwYO0iN6CTzQkE0c3dXEHS5cD/XIBK0km
	 oMR2pnRuCKvNnGgZ4BrOMZ4MF0lVparMXqoDBxM54XBusM7v1IkzB3zlPh+SeMav9tR5Q
	 dU77O9Y3yQ8LUthbL4YaA3GNplE5X+r/EJIDhxEzFGe+6B/5lK66D+vShFn/jQ7FgRbM1
	 UmB60ViEBAdgJyVikuXhDLlRYCPu4mTAYz8vUcSgGeB0tZcz+7CnL75xAUDbfDRhVCVqd
	 H9UB2PK5XUnyBScG0dtHg6sB1X71gROHm3/18qd2ug+xq/85cZz6O0n8db+ydhmF61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bez2jsik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FE0606A31D;
	Fri, 18 Dec 2026 05:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bez2jsik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFA81F000D9;
	Fri, 18 Dec 2026 05:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572220;
	bh=Tn3dkyutsnCGxsCQmRBCrzoPYbJSSF3zIhcEyWXjLZg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bez2jsiks/lbW/ccCjz8I4ff+pUsGIyM4vIZpSxnpXY00X41TPYqi2hOIkgY8j3fx
	 gCiXI8tsEvAhI4PBVh1w/85HNTRrVqHn8Z3Kb7flIf49OdoNkuT1iZhXkwoV5dPAh/
	 BaarTZcEJodqmZ+SvLl7C/Bh71u9Py3eBS4Hj1UdbV6JeUJGDmhIkbKTMQ6vP303nm
	 rafTJd3S+IKL6o+00NMCpj5e9dfyMrh2UIomZB5dVzGd1fMFJxOhHYGn0fMI2ambvi
	 MmOyIoEsTRgItjnrzAo/hBerG+kWQyOfQH7JZKLw9QyHcjuW7vcvrCgFezlghLBjfQ
	 REVnfOOc2d4/A==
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 01/18] dt-bindings: iio: adc: add
 samsung,s2mpg10-meter
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, 
 Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
Date: Fri, 18 Dec 2026 06:36:56 +0100
Message-Id: <179757221647.23741.7251651991411829190.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 22:34 +0000, André Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> measures current and power using a multiplexed 12-bit ADC. Its inputs
> are the outputs of the PMIC's buck converters and LDOs, and three
> external rails per PMIC, each sensed across a shunt resistor. The power
> meter also measures the voltage on the VSEN_P pin of each external rail
> and the battery voltage. Up to eight inputs can be measured at a time.
> 
> Add a binding and specifier header for the power meter covering optional
> channel labels, shunt resistors on external sense inputs, and consumer
> references. All outputs of the PMIC's regulators can be measured
> without further description. A channel node gives an internal rail a
> label, or describes an external rail's label and the value of its
> shunt resistor. Consumers refer to a measurement of an input using two
> cells.
> 
> samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
> compatible because S2MPG11 has a shifted meter register map (an extra
> control register shifts BUCKEN, MUXSEL and LPF registers, and moves
> LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
> with different current and power scales, and lacks S2MPG10's DSM offset
> trim registers.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 124 +++++++++++++++++++++
>  MAINTAINERS                                        |   2 +
>  .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 ++++++++++++
>  3 files changed, 200 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
