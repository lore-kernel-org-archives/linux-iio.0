Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576178;
	b=r5qzEGAeCD+83nkgAXGyWFV9GKYEqom2eI0LUmFUSd/A9LMYdrQIsQVXbI3vii4ObBYV
	 CHdEbUelgcAz7ZfOrPDt7zeucfOf3fNRTTOXF5jzEzA9m0v02dWR4PE2nldjFfpmsxiDO
	 tN6JShuRiJOSU08R/eC7ViTFQzCHeL0OyhKAfypiRC4OMv9H001Tc3cJ1MkGuSi84LppF
	 9bMBr/4MUB+UL6oNiHGOah58AYLjAZ0cL3Qn78eRX+ZGwKqIkZ86LEtBX2ZOJrtPKj6my
	 pJsMolqVJuZJuzZ8Yb1xc9yeaCeFrKpHlmOaehTIlXhBj0F0tymruy5UwoGhWr2seBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576178;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P0a2yeY/Wm6pcpzLmYwKd/NTkPIV5H1LtYOfw3Z36Vg=;
	b=E5u04S1E1POkh/5VAi81VY5D2rgVoA5OJrIsdVBNk7D9ktijOXcEl0c8Q01mQRROGFGc
	 3fZXCmyG3q4pO9ghOeozHFMEYUegRjXS2Hfo65N3xMun9x5UpFLflCwcpUyVfsJudVMJi
	 Sm/YIVVgSaA/WVCpjz6BZVwwgkxTl4qrAmAqtpxyIov18CDQKGJxALY3qLcU9Mi29Y4iA
	 VmstjSPvMPVzJx8jpV2SogDNd8t0SUEr5Ia43gh/OUzTAtaOHbcLoYW+gxm+q7+2cuFaK
	 eXzKI5bGRfnbMz3s8w53XF5Nt9JpdVcOhfoe2pl4b/1ciKJFkFLSBvbsmYsYchdGSqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIZdVDFD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03B1606A685;
	Tue, 29 Dec 2026 20:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIZdVDFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741431F000DA;
	Tue, 29 Dec 2026 20:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576178;
	bh=P0a2yeY/Wm6pcpzLmYwKd/NTkPIV5H1LtYOfw3Z36Vg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KIZdVDFDZW2c06WkVMH/5vmefhgn44cWiYIli+ovMNsMyrjMFw7bmuCrv2xjoQxEO
	 004Jcw2hY6ZGWvzYip2Tz8OvEAVCDEWY1Wd2VqQKPLqEd/sLWnnscalSjL/7prlwLW
	 jQalorRmPvBMBiszJzWmevCx1blknFfJEwgLhMxwFtdvCsaCvglPY8qnqQdz3QiA46
	 S9/Ac0/PrZII8xYTnQMv71WvNamJH1VVq66WbU7WT3wZqsovdZ/bkigHuQOxGg23NL
	 saPyF+AHNH0fdYTB3fuc/31AxOhyu97WQ3Ft1lSGXo1fHADkbQ1SMs6GNSf/Juo9WF
	 pnS9p3XcpFWyA==
Date: Tue, 29 Dec 2026 20:29:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v7 00/10] iio: adc: at91_adc: cleanups and
 device-managed resources
Message-ID: <20261229202927.5dde3940@jic23-hlaptop>
In-Reply-To: <20261220130240.77a0ec79@jic23-hlaptop>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
	<20261220130240.77a0ec79@jic23-hlaptop>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 13:02:40 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Sun, 20 Dec 2026 14:21:14 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:
> 
> > This series fixes a NULL pointer dereference when unregistering
> > unpopulated triggers and continues with a set of cleanups that move the
> > driver to firmware-agnostic property APIs and device-managed resources.  
> Series looks good to me. The question I had on the device properties
> thing was more for my own interest than something that is strictly
> necessary, though if you spin again for other feedback then add a note
> on that. Anyhow, will leave it on list for a little while to give time
> for other reviewers to take a final look.
> 
> Thanks,
> 
> Jonathan
> 

Applied to the testing branch of iio.git.  I'll rebase that on rc1
once it is available then push it out for linux-next to pick up.

In meantime any last minute comments are welcome!

Jonathan
