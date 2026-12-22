Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939535;
	b=YdlHQlrEbQPOGAgotfDdECrU01wAFHsnkOInfh/xEFfJbIQwz4EKDWPo5dflHnAao2KT
	 IaLJTGNR/nCxLPzLEHmG1ddq9SMdihrv9ur6MmmqIPaOUgvss+lAdyKJzFsK+0EUYWOpE
	 H0z6u+8AN4WIaSED+v8VJXXfwuKdmriJmQoMwdwBEVZdqbxXP6DW0jv40x7SEu2uahJGc
	 7I6kg32ZYF20cNCdrHAP8PjyT8j/5QMRF771uxAfVox3QWyCm+I/jbKfC+kTPnZGjIsqg
	 w17L5WOge/HwFcM2xAYRjoH4pSW8wuQ9yZy8AgePX2oWADsVMK4pAihSphXEjD2Dilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939535;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AolmSorCBzOhV9hiAWyMMjtDOU36fu5Q8p33c2iuQrI=;
	b=SvBUt4d79Be+/UPs3mdYsWE8sZ/LuY01LWtNWap7vIcRSoxBoCxwtuROReJ/PXG6Wq06
	 iLB3mKEXCqNvQn8AZVfB/NwWaH+ZserDnPx8AUQDX4fKhyymI8MOGQ5cmBDV3I1Zs+8+9
	 nfOPfQpa+hqyEEqQ5hJ7DUGFlQTb+oSD95gOBw9l//YNDx2XAlKipj6CEuYWaLb2cv8e6
	 jEUxGtPyNblM/XueJhgq13D4s7suvOd2WS11I6tkXQxpyf+6StHOMO65pBg+jpS80DRoW
	 fbsG0N6mRQeGWy3M60PGdCuV1opz6NMQWAwNaiUu0yxsf6JqGmZAL1A79fjbJ+tGjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CPPvnOA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BBB606A69A;
	Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPPvnOA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FDC1F000D9;
	Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939534;
	bh=AolmSorCBzOhV9hiAWyMMjtDOU36fu5Q8p33c2iuQrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CPPvnOA/p//UbZtQJg2Y2vKRkIi36IewNWNNsx3uenCBhR8tL7NuooODJKWD/9tZe
	 fJ9Dfp1G+7Xy0NnOa5Lmi3PIwg4wEPGldRi8M7lJ3WaZefmw34qqGScxKFvKgCR2Pf
	 6VvfCjYNK2otSSGqPeHERs3oZVhRbqgtpnmFSC8+3ROUUoFa7/46r/vrzdpuHHS0vk
	 7dadH8td+WQz5YgZ94yHtLseI0QOHz17cRM6k415HQCp0drEN5nGlcgLz+I2KXRdcw
	 9llu/+ncnhIMICUzxIW8O9olwutO1aeWDjddnkWx3LM0nHBecbAXVco8ofQxdxSdap
	 6ov9l2HRVn+7g==
Date: Tue, 22 Dec 2026 12:38:52 +0100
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
Subject: Re: [PATCH RESEND 6/7] dt-bindings: arm: rockchip: Add Higole F8R
Message-ID: <20261222-speedy-bird-from-atlantis-8fe366@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-7-dieselnutjob@tuxtab.com>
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
In-Reply-To: <20261220223720.483103-7-dieselnutjob@tuxtab.com>

On Sun, Dec 20, 2026 at 10:37:19PM +0000, Philip wrote:
> Add the Higole F8R, an 8" RK3566 tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.

This does not belong to commit msg, but changelog.

Also, you cannot test it on hardware.

> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Please use full name.

Best regards,
Krzysztof

