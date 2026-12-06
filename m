Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591852;
	b=uI6jGbDtFiBID9LfnenRT902AiVwv9E91UPpViD/1u7kdTXAWLu5IblOgHm6S2h7xJiU
	 Q904K44Tz4wGdVHxdmv+r1Fq74xslHbpO47T3qAMhIdI/sW+MReLhbySTUGxpLp0Rcggo
	 4Y4CUhHh9vQuyruKRka2EGk+JjuFSZSVx8OxHJAiBf8S8euX6ETQZKiXKZc1yLkB8YiTT
	 Cn39Un5ZPEXbiy8J1NlQTt5dfipirQUTqB8II8mEQo5GGnG7ZEiZetJwACXPLbmbGMZee
	 xFQj81/Bzfm5ZjL5uSBo2VHU4h1Ik1vlsFbYUfx+oaDal9wh/lGmYgXkIiSU6Hniv9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591852;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ntvf/s24q1nZ5OB8SIuPTxI0NXBJTPpMAzCtC7bj4JE=;
	b=hKBsuoi6As5ski2ALbWfDsXRGgXw6wpAVvPbGmUuQwMrz2K2r/7FvMly6SSHPsIdGCbS
	 sHb014vRItz7tRERIw7lqfjGereBq5jR7DZJmsbc31p7hC0201ZOjbFvyiuriu1d0HM1G
	 /MjXIJfdHjJALIhiGZ/AUaKGFibYDV2ShrbeGGwBItaq7lOl/DPe2TZ3Ep2KMO44+TKAg
	 cLq2qwIqFPuO60F3ZOzJR81GJM1It0iGbGrWLs30y/EuBft7ApYKPuxT2ffR55ch2me+t
	 4L2yUTmXeuxRw1D+38aSQaw3kPEpanI0L3BMV724WOLaT3rnmgFiHrJg/mh9eZB05qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMQjcTDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F96606A31F;
	Sun,  6 Dec 2026 21:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMQjcTDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624291F0092B;
	Sun,  6 Dec 2026 21:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591851;
	bh=Ntvf/s24q1nZ5OB8SIuPTxI0NXBJTPpMAzCtC7bj4JE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gMQjcTDtGMNCWrDPq1XD6iwHGOn+b8gBuCyBS3DzZJMvTRP0XKvy9mR2sh/xCPMbT
	 2d+Wi9xHdC55Uf99gdFypg/eOYs448lFwac87iKb3UO+SGRIw3t/hXMmJ80Lhzqn0o
	 SnPy+hkneffBv0p6sgPGJmbpHinvyzKqPXOBPBVFNwBeQjZG9QKXgybBItkxzeJJX4
	 PCFfYOp2z7Hx9V3OiMEgaIDvb3MOi70tFPry+3MLOqtnDcb0OY1mqjiwaDEsiEBXXl
	 wr7GVV99/QFMUFGavfC7SKbsebqGLNBiKDFP5avs9uq9e0liITSn9XVTwM4DJ6bSZ1
	 52f7KUN1jgarA==
Date: Sun, 6 Dec 2026 21:17:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Janani Sunil <janani.sunil@analog.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor
 Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261206211727.49a590bf@jic23-hlaptop>
In-Reply-To: <20261204-tapping-same-ec1be55a21f4@spud>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-17-18578ab50524@analog.com>
	<20261204-tapping-same-ec1be55a21f4@spud>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 17:41:24 +0000
Conor Dooley <conor@kernel.org> wrote:

> On Thu, Dec 03, 2026 at 04:19:57PM +0100, Janani Sunil wrote:
> > The AD4171-8, AD4190-8, and AD4195-8 double the analog front end of the
> > four differential input devices. They have 16 analog input pins, AIN0 to
> > AIN15, plus a dedicated AINCOM pin, which CHANNEL_MAPn AINP_N/AINM_N
> > decodes as codes 01001 to 01111 and 10000. Those codes are reserved on
> > the four input devices, and V_BIAS and CURRENT_SOURCEn I_OUT_PIN follow
> > the same pattern.
> > 
> > The common diff-channels, single-channel and common-mode-channel
> > constraints list the valid inputs of the four differential input
> > devices, leaving out AIN9 to AIN15 and AINCOM, and the excitation pin
> > constraints likewise leave out AIN9 to AIN15. Relax them to the full mux
> > input and I_OUT_PIN ranges and move the four input restrictions into a
> > conditional on those compatibles.
> > 
> > The AD4190-8 and AD4195-8 share the AD4190-4 feature set, while the
> > AD4171-8 keeps that of the AD4170-4: an integrated DAC routed to mux
> > input 20, XTAL1 and XTAL2 pins, and four excitation current sources.
> > 
> > The new devices have sixteen analog inputs and an AINCOM pin instead of
> > nine analog inputs, which requires distinct chip configuration in the
> > driver, precluding a fallback to the four differential input devices.
> > The AD4195-8 only differs from the AD4190-8 in its guaranteed
> > specifications, but it gets its own compatible to match the AD4195-4,
> > which has no fallback to the AD4190-4 either.  
> 
> I don't love this rationale, it sounds like "this old thing was not done
> correctly, so don't do the correct thing now either".
Given the driver will handle the separate compatibles anyway
why not just fix the original bad one?  Makes no difference in Linux
but avoids an example of bad practice.

Then do this one right as well.

Jonathan

