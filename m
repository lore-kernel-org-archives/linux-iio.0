Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781300;
	b=yexYV+5r6eyZIjzUrDX1p28PLw+Y9WO2l79Ck53mWh0AxpEh4KsWy6CpzrJeAuO5cgpM
	 j2LvxOv+4fY2zN7YuJZ/+4gGVvCNBzFsGuyg9gUcSI5sDRxL1ZpKy8oOYVYo6w8MTutO1
	 uIhcr/CjQF8/Mf3/CbsDl2Nsw7mr/RcRU5thH7IqJ0CFVqyCwXvJV1LZvu+IWALiz3Yi7
	 ArbIxl3BwSQFcccSFp+XGVHJRdq5KbJkXYpWJX+pt0b2Ypgn4bojoNaHYaxd7D/6meqxk
	 2PIo5X8xIk88CA+1MbjHhIOAPbK5XvfClfSIg4rHzUApU8Lqdlf/EYPo/T0WZ8cS69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781300;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L0l0PzZlPGRyBA4KCOnbDJ2Qpw/C/cE3JYtnVxIfl88=;
	b=b4UqoDMNJNZoEw+nMA/0w8T8hArPuZyZo5vPXgn99oV2uxCZp15xjKMFCsveV02R35pf
	 V2Oj9xT3bMGWn9mtWh7mlwtKovodqLV/N/JYDFQZXGUqVdWVJexAFYw5WZpOvSb4GNiAz
	 RbQgxxri9JheuyEFMpZ195eAUxW5SJ2YTb3p/VV3jd9yh49nFBekGPw5S6AGcxbcLq7+1
	 Sm50XKL1XmAWreSptsxxEA9iRMpK0lljLxxkIW7FVr9XiGGLK19vOcL8PFylriQDMblFj
	 Rk/rbg9RmCpgG8bTYNb/39+9RRkoz0QOAxrIVuzFhQ7sed/hM2S8/KPwSd2sh9FtsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5jnuBc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8627C606A32F;
	Sun, 20 Dec 2026 15:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5jnuBc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9519D1F000DB;
	Sun, 20 Dec 2026 15:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781300;
	bh=L0l0PzZlPGRyBA4KCOnbDJ2Qpw/C/cE3JYtnVxIfl88=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=m5jnuBc3391xGC2eRz3eNJ9MwR9ySu5oe7NPnYMX5hJ1nSWQeIucaTEuHgVUWorFd
	 1gUURmXQ/bqkSPDPdzExRAMtJcSPF9maTFRkkE+2vO7rYbq5/lZDoHuGoSry6UPIg3
	 E4Y5wxg7QUsz1IQNuXNOpzgKKUG1K2WyL8+rFTewsvyuHiFq3AdiP3XUv4YVk2fsBO
	 1Ufue1e1LEKilpZsahZs0L4mG3llhdmUlLbbHtcfmIhXkg82SuOXXSYugsstpyUkoR
	 0niqzP++e111oFuHcp5dQIqkX3bFFhj40zE3/3htzyQ5ZqWPMUZuy6Xw1s+gqFfaIq
	 aBEmn2IMhEGpg==
Date: Sun, 20 Dec 2026 15:41:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 05/21] iio: adc: ad4170-4: Fix out-of-bounds accesses
 to pins_fn[]
Message-ID: <20261220154129.41e151a0@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-5-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-5-8c0cc98464b5@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 16:10:25 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> pins_fn[] has nine entries, one for each physical analog input, but the
> binding also allows special mux inputs as channel selections. For
> example, it uses common-mode-channel =3D <29> to select REFOUT for a
> pseudo-differential unipolar channel. During probe,
> ad4170_get_ain_voltage_uv() reads pins_fn[29] while checking for VBIAS.
> A device tree that follows the binding can therefore trigger an
> out-of-bounds read.
>=20
> Only look up VBIAS in pins_fn[] for physical analog inputs. Apply the
> same check in ad4170_parse_external_sensor().
>=20
> Also validate adi,vbias-pins before indexing pins_fn[]. The binding
> already limits this property to AIN0 through AIN8, so this check
> protects against malformed firmware.
>=20
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, th=
ermocouple, and RTD sens")
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied.
