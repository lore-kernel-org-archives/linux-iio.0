Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939467;
	b=GRPl+0eEyOSp+R++2dJm294IWNypVSz91JEfk9krwjvcTZD+30lKYkv3FJ0tvF023noN
	 b1dnewoZRLEeBlZCeWtg8CaX2TpzGJBd3okp7qtJkh9ShZrEGNIqajxTER4S0S2Xs74nr
	 +hWQc38gkmMWl4gVC28izcixdhK2F27DQyRtKvo5MCdPpOyxfObolZ33E2/X3D6lNg6ln
	 ykE9065s74JCNLWM6B/QAfDpCpmRYadxM1Fcc/4Ft1DM9wDAJceOZW5+bRou3wB1fll97
	 nQbrCBXvC4rL2WbfGupTI4N/V89K0l3xDlPb+AoDvElun1bT0mWu2botzX78h/wrDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P0jQdnJVJCzCQ+A1biiCCyGjANm2EpKZzyiNyj8SD7k=;
	b=JHe1W3+BkJbLiPOzFEYnDUG6SimEJhTXC01/1foQgbTlf0JEg4xMXJ6IXPfwl990BR28
	 DTo5tdurq3y4eRfHzNjCp0xEhI3mPiaj/R0MrWkHoYoJ8MTV5T58NcjZonIZqFdXF/yHw
	 0YXVbLa2UGLkFmTjacrqaiDZvU6SStKJ88c500lMhtloQQXwVDfVRlHvtZcXFXYNztDL9
	 EzLCHRQJnNF3I/Q5n07OdFvFB8M4Vtq2kAno8EKbwTTktCxAgPs790y9lbkuUJHwF0tu9
	 7VilvULN3aM0t/R0SbhdAUIR0Yks71wbqm41itzu7J5n8nAPnYSojMM71HIMJPkBx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gdIZRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63CC606A68C;
	Tue, 22 Dec 2026 11:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gdIZRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7051F000D9;
	Tue, 22 Dec 2026 11:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939467;
	bh=P0jQdnJVJCzCQ+A1biiCCyGjANm2EpKZzyiNyj8SD7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e1gdIZRwPkVoeOowOWqTop8gwCjbcDiSxXWNe8TRlfAIuyzDUQTdBrFv5TUIrSihM
	 snZn/Ltghq15/0+7qEUtEm+SjXKH+xzTXPUahPZKhRgyZAktPi+O2u9cC/Y/QAwFTK
	 oXj1wbP9Px4fchLwEVh7iskz1tYA/v9yu8XZDMu7vNq0QiSh4Q6CX9YeQj+DAHSP8A
	 03IhoETRXu+UU/A15FRGoh0tK3MhX0t/OJ5KMtxawVjnRqWRvGSxcyR+o3Upf23813
	 wcDr45D1JnyXGbSzIH1j3cbhZu2aePsakXDVwidYMAd/YhWST9cjUNwqllo35ZN4hp
	 uDkwklxaJr6Tw==
Date: Tue, 22 Dec 2026 12:37:44 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 2/7] dt-bindings: display: panel:
 jadard,jd9365da-h3: Add Higole F8R panel
Message-ID: <20261222-meticulous-junglefowl-of-effort-2792eb@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-3-dieselnutjob@tuxtab.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-3-dieselnutjob@tuxtab.com>

On Sun, Dec 20, 2026 at 10:37:15PM +0000, Philip wrote:
> Add the 8" 800x1280 MIPI-DSI panel of the Higole F8R tablet. It is
> built around a Jadard JD9365 (it reads back ID 0x93 0x65 0x04). The
> module maker and part number are unknown: the F8R is a sealed,
> waterproof rugged tablet, and opening it to read the panel markings
> might compromise its sealing.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Same problem.

Best regards,
Krzysztof

