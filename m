Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409472;
	b=wOdigLdSRcKta0AxnVhwD1Q98o02l1kOh4U3wtHuC68Ab9AQTD1laHEdEbrw22IvEc6n
	 E5iIkHBzPr5J8u08cXnKKswpdOjmWUSfVLbYJq6SQg7RZ+s73uYdJU2ODzEzJ5Yi8mtEY
	 tqRDQSNgYEID0m8UU21pdVQjBEJbbExoJPj9MG+wilCK2O8ijX0shQlmvnZjBqYlbJGUL
	 ARGW9rLcKxWySe8xmgfywAEY6xocMD5xHR9VO+h7C7zSfk5xCTMoDAEvKtqvyuCn2QMmF
	 axqKvMfCaZrAuWY91R4lu3pThnbZXJAv0Jq+F8ffPmkL7ZeA1l6OopuhlX7qVa/+WGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409472;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VWPRneT9H2EeyaZXMhTu8Mv7iKEWFV+dnt3qMDdNvOE=;
	b=dA6E6/4D/4D1wyA7Ty2maA3tArQrrn7L81w4eu+RUatLG9OLZW1QfFEVK6vGi4tNgEpY
	 YbN3dUNV3JPxXGA36Fzo1YkSJWzR4O8t8WcaxCZQnxqTiW6FN73yc+YZaVNWjZtbZdP2X
	 lpgUxx1jE+AbFRdfw3gAHTf6bwTzOUu9cJA0l5e3oHVbTmn6eAMnaSJ05DX+jeOnVeBQQ
	 jxAJiG3XIBrex/pznaghJgYgiQWCAGogOQWSdQXL5UBJeTRRj+Xaag+GlY2zXjnt9ja/H
	 zL7k9T4DRRYGwMtDh9xhk1OT9p9C0zejRTNdEOIKl8NV/KiDcmnjrZLd673Y6624KIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jekvaqXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88F1606A31F;
	Wed, 16 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jekvaqXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC4D1F00936;
	Wed, 16 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409472;
	bh=VWPRneT9H2EeyaZXMhTu8Mv7iKEWFV+dnt3qMDdNvOE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jekvaqXL2ukTDF2wSSxijP+VxTQ4P4eYr6mZnQQ8EvPNjG09z3Rs0WVX0cdZ6mTvC
	 X+u0f0yJsgs9E2YXG/IZzkJ+otKWOkKlg4qs8g5xzB1Sm3nOfzngMc1g9mkkmXKF7N
	 TWMTtnStMOSfKF6EwNg8qFFaAJ8wpKdhyG+Sv7LMtpBPBPRJW68T5FfhtCuFnW6f2K
	 3O0RVlnl+ljJtlEQ9w7J70gwD3+OsCLkE3ap3wCpVfqBx55ULQJKbTU34PzIO/xXVF
	 v48e4TZmvMw+jXso/gvtBzt8kfiak7uImV2H/vqirZ+Sqin0TJNSVhUzxOjDa8fkkh
	 bqxZzOrDeLtnw==
Message-ID: <f01dfd37-85c7-4578-a77e-5a60219e8002@kernel.org>
Date: Wed, 16 Dec 2026 09:24:26 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 06/11] iio: ABI: add power, current and energy attributes
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Vincent Guittot <vincent.guittot@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 15-Dec-26 16:44, André Draszik wrote:
> in_powerY_scale, in_energyY_scale,
> in_currentY_sampling_frequency_available, the label attributes, and the
> indexed buffer scan-element attributes for current, power and energy
> channels are missing from the ABI documentation. Existing drivers create
> the scale and label attributes, ad74413r creates
> in_currentY_sampling_frequency_available, and buffered multi-channel
> power monitors create the indexed scan-element attributes too.
> 
> Add them next to the entries they belong to.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org> 

-- 
Kind regards,
Joshua Crofts

