Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189948;
	b=CwE/stHvWp7vkxiK5fSNtfIvl/QOfoy/vN0fPaMn4AZSznG5OQNyA+n0+Py6jWt04Hqu
	 qn1+KgGoeLQ5+TKi+L+EU4ub1ufUf/27M9m7zLC9P5ulYkA5L7X3y4rExKQk+9zgz814m
	 MSTuiSgAyzWdl7vt05HrpVHFRJ5n/48ECi3KVY9Zam9x0qvjVaXb3RHFOZZg4qPQDfyEx
	 Z3qwOlUyEsmO8ypWfvzcE20ADaTbgmxEm0+RSKcJu9k2MxWsNb5laNg2gMzU+CX0pnDel
	 Yo/HQ6j/NOXhj2ioN4VW5uoqIoNQWGwjU5VMN0D0VnvlAD8P4HZXWtfMMGmPEWrqP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xn1YkR2Qcmg8522Qtp575p6dAv6rsRtuyO6NmJUt9tU=;
	b=2OQ53vrHMV4HtThjfL1mp7qyTbVtu74ZP1vmnkaz2/Mi3j62mDZEVuixA02Pqi/Tmeyq
	 whXVBGSByof83rSrhzPIzZ5/2ZfxIRlvQ1htXlyKcxK0sHU/wwdckLxBgYI5vN6+BrAny
	 XKKIOBdnwl41M931NVopIU3ArEC5JVzNkXaGrDC29lFyLgccHIt2iMBWqrBaiahir0QZO
	 WFWLEpx4K15wFlH6/C+3xM1gs17Bxy/RYxJnskcAeMXL3FrAMHcJWPnZbc3L918jZwL1Y
	 JSBkalu1bbb1wtsPGFda/sFRgqk5RmUqcWeFobspeZBiJBNIx3CYjrn/U9G5rEbF50g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INJu2sKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671AE606A31D;
	Sun, 13 Dec 2026 19:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INJu2sKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9C01F01562;
	Sun, 13 Dec 2026 19:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189948;
	bh=xn1YkR2Qcmg8522Qtp575p6dAv6rsRtuyO6NmJUt9tU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=INJu2sKiaNOxCaB32VapI71YRen146UgFIdZu7n9bIUOqGFkMx9a9XFty1vc3GXsi
	 VaxV4Z1nui3VdMeQgJAbiS4gs1sekjsQ3UtaB7jJOrvgQTouCtwXNtaLATWtLyDOWr
	 bATxndhKsO8AL8SnMrUB7a466Ldaz+tPXK6rPZz0d3GayAbPl89Cg0+Aaz98meUupl
	 P29K8Zht3hlA4yr2PzCxJn79MKhbXfdUM164LkQBK9aeh+6Zr+SOLVhZZmAwGoSzkZ
	 SAIAHVE5HYippsKQNjzItGjrdTyVSP4rqGf+bEsKeVKK/5ZO1BHOfK6gGO3MQb2atx
	 g4QOUozF1TaNw==
Date: Sun, 13 Dec 2026 19:25:40 +0000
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
Subject: Re: [PATCH v2 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261213192540.420685ac@jic23-hlaptop>
In-Reply-To: <20261210-playlist-skewer-cc13c4c91d42@spud>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
	<20261210-ad419x-release-v2-17-f51041539ebe@analog.com>
	<20261210-playlist-skewer-cc13c4c91d42@spud>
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

On Thu, 10 Dec 2026 18:35:50 +0000
Conor Dooley <conor@kernel.org> wrote:

> On Thu, Dec 10, 2026 at 04:52:29PM +0100, Janani Sunil wrote:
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
> > The AD4195-4 and AD4195-8 use the same programming interface as the
> > AD4190-4 and AD4190-8, respectively, and specify guaranteed limits for
> > parameters such as integral nonlinearity. Give each AD4195 its AD4190
> > counterpart as a fallback. Deprecate the standalone adi,ad4195-4
> > compatible while keeping it valid for existing device trees.  
> 
> Hmm, I don't think that should be done at the same time. This patch
> should just add new devices, redoing the compatibles for the existing
> device should be a standalone patch.

Do we care about breaking validation on out of tree dt?
The driver will still work, it is just a case of getting a different
error / warning message from the one you'd get for using a deprecated
binding.

So my gut feeling is just fix it with out keeping the deprecated entry
in DT.  Separate patch though.

Jonathan


> 
> pw-bot: changes-requested
> 
> Thanks,
> Conor.

