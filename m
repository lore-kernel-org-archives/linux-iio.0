Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308857;
	b=sU7QAk6bjCb5jR3keOvPCkWRrs34ag6ApSnoz8eVIebDI7ZfFXUs1XQuiZ8SJ9hAJkXB
	 2Wb+feFxj+Cd4qW4gMYsj7pxOxoU9g3NWo9FIgQc0he0HOfhqSWskF7b8Mn0M5H0IDaDE
	 7k4GT7d+UZWuTp05oAvKXvXXQ/Y2AjtgiTV/mr5Sj0kc4nB6aUxdJ/JqeCbtT7MGovySa
	 KMd5KwQKveztFxKITqWtf5O5wQD6TZmg2+yBdP5EaSTCQpSgn8XqzkoPj1Tg9LuDtno9i
	 ZeWflHoYj/cg/IVxu8P5yy86xPE/0ieSTUw/+Mm/NZzsNHrbp9caonzwDxsWU33pftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308857;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VAQy9Riw6+v1SfPf1BWUjRolpIOjl1baI+IrMkW1mQQ=;
	b=e5RL/r6fj7zGKhYDuZL0qR7zpvpJeELfPTrP+8AavL8X+EvZckgylsLJ97QoE+x4OEms
	 zj7Rn6oyoIz1YbE4CrFD9KzoYmKW+49BQW3KNa0TBB0gTnzvry9GNJXXSzIZaZ8GlpuJY
	 J6EGr6WneRpt59ydKSGk6znlWascCxkv94v65OieQEOgmZTPzGpmkZlDvcc7v7q9509Nx
	 Xk5gNnQnFJR97F9j6iklXtCHR0rFkC7C0niJSg5XU2RtNJ4a+WpGDyWnisAqFswOoPm8w
	 lcTd2eWGr0FyOgBxoj0kffj9Zj7gM6E6oWPuvglmPW4rhwwGO/bCzfoUQ9S2xr+X5IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fee+kp9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC991606A32C;
	Thu,  3 Dec 2026 14:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fee+kp9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1D71F000C1;
	Thu,  3 Dec 2026 14:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308856;
	bh=VAQy9Riw6+v1SfPf1BWUjRolpIOjl1baI+IrMkW1mQQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fee+kp9PgskQtFfDk9vKhBLjqIF46AkZwDQliiAj4ozWCI3nJeowOvpgFPSHfyh4c
	 D5DVRMS6ScUZ4Aga6SzoVmhGcwY+o9rsmIghUHA8Yq1L2Tj2o9dc94kDLDlEnfLXkP
	 hA0BZ2P1oaSQcV8jBS4yJDgnGHCOgotuPpaQRwUoY/6oibHdRFC1Pm4jGm/QwozRlY
	 /1wkjlvTrg3oPyC9J8oAvXb1IMJk1uXVttmT5P+I4nT6TAPSvoGCHWssyhp4PWm/3Q
	 8q6EDX+Oggf784ME0NLLX3QvQ2S1oo2G6z/TqQrVUW9eAr6drF8LAIx1CXKPcUcnya
	 3IaFpumWoNIXw==
Message-ID: <b5c22a0f-0576-4638-aff6-a3de9ffa1d19@kernel.org>
Date: Thu, 3 Dec 2026 15:40:52 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] iio: adc: ti-ads7924: Wait after hardware reset
To: Rickard Andersson <rickard.andersson@axis.com>, hvilleneuve@dimonoff.com,
 jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: kernel@axis.com
References: <20261203133922.4047959-1-rickard.andersson@axis.com>
 <20261203133922.4047959-2-rickard.andersson@axis.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261203133922.4047959-2-rickard.andersson@axis.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 03-Dec-26 14:39, Rickard Andersson wrote:
> From: Rickard x Andersson <rickard.andersson@axis.com>
> 
> After the reset GPIO is deasserted, the driver immediately writes
> MODECNTRL. On a board where the reset line is on an I2C GPIO
> expander (TCA6424), this first write fails:
> 
>   ads7924 2-0049: failed to set awake mode (-EIO)
>   ads7924 2-0049: error -EIO: failed to set conversion mode
> 
> The device responds normally on the bus some time later. The
> datasheet does not specify a startup time after reset, so wait
> 10 ms before the first register access.
> 
> Fixes: 4d82b2f98a25 ("iio: adc: ti-ads7924: add Texas Instruments ADS7924 driver")
> Signed-off-by: Rickard x Andersson <rickard.andersson@axis.com>
> ---
Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

