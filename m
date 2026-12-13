Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204755;
	b=vWz53HBcRBCMKNA2AN1GeS3seP7stZr158FoZ5Uky/1j2UAqzUhpaEA9YNaG3B6Vp62e
	 3wRsFPhUNrlrMFJQraPGcjeOHGVE2vb2/p3el4toYx7BNmJ/3TV9Z6pg7QhKzYdgVLZa8
	 jO312IPh2wziVGIDKvJ2KAOcCxr8OWuWijnTvi0phkyMc1CviC/liKC4ET7morYA51BPS
	 VTYAf+NR/P+OnSMo1eOsj2JJ64RUAgt0DKEhJx48LYVzQozggXRWcWMSbXmlVPZqmzpav
	 J2M50bn8d1AlxrX67b5zSV1n2fLbFRvDz/KyAJo/RPTMzukgDjvkkD7J2Cc/Q8rG7IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uc5cv8Nu0vulCxPIVHGkSAfeFSzK4EVFG4noo3kNUYs=;
	b=Xfrh9cfbG7sNqexC6osckgRxR212gWRrqX1OdwSBVNcy26eVMk7St3GPf6lAQmIZRG+n
	 c37mzi+5sDyO3KuiLW47v/GvpYnIU7a4t3f68LOyboUOmTygaUAgvztdkwcJor+bS/aMa
	 +VJSziezpDeX23Vsdx8ePpciv28Rc78KORcC3PaRpKtfgErNrLyt6gYSnvIs8+W3A9CfP
	 9ASz5T/tshO3169CMq5Sr9anxgJohm+t5Mykj4J4I2gyPYPhIYl9zx23L9xendxJ9npb7
	 Pg/zxS1JQQxhGMypcS7lCfcid/XH+fVIx9wcQPtmA1nZHNlj9J0z74XXjduOrZQdXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzbSg8VY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FA1606A31D;
	Sun, 13 Dec 2026 23:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzbSg8VY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21BC41F00936;
	Sun, 13 Dec 2026 23:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204755;
	bh=Uc5cv8Nu0vulCxPIVHGkSAfeFSzK4EVFG4noo3kNUYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mzbSg8VYdLMPRtLsvAY+ZHJrCtS8AoCqkpegFwK5qLwPwvjbcEWwksDGACwHpoENY
	 C9erkfvZGrAd4OroJaLK9NmMWRg40Abjfg530zivIfHDCe0EAdf8nl1K5VeYHtwdMT
	 JeXsKudWJ3jKcUQUD7hvhtAPFwp6ow7DsjZMlmvpNClDMgwPDlnAJE7ilpcUq31SJU
	 tZA93nC1TttDc2ebgmlH49h+noYtMKzZtDLarmtgCl95KeheK9ODugvkjizvYCht4i
	 Iw7VyZlMa0utDvIpLf8uy9dlo6bJOa7twftPpYZfzikO40kvK8AEjYUae8YUf1NVjT
	 6dvBS1WzKn/DQ==
Date: Sun, 13 Dec 2026 23:32:26 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor
 driver
Message-ID: <20261213233226.61bf353d@jic23-hlaptop>
In-Reply-To: <20261213214843.2830338-2-tadilhusrev@gmail.com>
References: <20261206234409.0ac7d635@jic23-hlaptop>
	<20261213214843.2830338-2-tadilhusrev@gmail.com>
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

On Mon, 14 Dec 2026 00:48:44 +0300
Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com> wrote:

> On Sun, 6 Dec 2026 23:44:09 +0000
> Jonathan Cameron <jic23@kernel.org> wrote:
>=20
> Thanks for the review. v5 is out; what it picks up from your comments,
> and what is still open, below.

The comment about still open rather suggests that we aren't
really ready to move on to v5.  We are at point in the cycle where
nothing new is going upstream anyway until 7.6 and merge window for that
is about 3 months away. So plenty of time to discuss any feedback
before moving on.

>=20
> Still open (I did not want to hold v5 on these; planned for the next
> revision unless you would rather I respin):
>=20
> > For some of the corners of error handling it may not be worth trying
> > to paper over them. If we have to reset the device to recover that is
> > fine. =20
>=20
> Agreed in principle. Could you point me at the corners you have in
> mind? Most error paths already just propagate the regmap error; the
> chip is re-run through reset + initialize + mode_normal on the next
> bring-up, so "reset to recover" is the existing model. I am happy to
> drop any handling that only papers over a transient bus error.

I think that was a reference to stuff that sashiko tends to focus
on where it points out a sequence leaves us out of sync or similar.

>=20
> > I'd be tempted to use the __must_held() marking for the function
> > rather than runtime checks for this. =20
>=20
> read_irq_status() still uses lockdep_assert_held() in v5. I can switch
> it to __must_hold(&data->lock) if you prefer the static annotation over
> the runtime check; I kept the runtime check for now so the lock-not-held
> case is caught without sparse.

What's the purpose of having the marking? These flows are not complex
so it seems unlikely we are going to get obscure bugs slipping in. For
me that means the lockdep markings bring limited extra value.

>=20
> > Not sure I like the getting two references part of this ...
> > Go back to old style manual handling of the pm state for this one.
> > That may also mean manual unlocking depending on how you do it. =20
>=20
> Not reworked in v5. I will switch events_on()/events_off() to manual
> pm_runtime_get_sync()/put handling (with manual unlock) in the next
> revision rather than the PM_RUNTIME_ACQUIRE_AUTOSUSPEND() +
> pm_runtime_get_noresume() pair, so there is a single explicit reference.

Given you plan to make that change I'd have much preferred you did
so before sending a new version out.

Thanks,

Jonathan
>=20
> Thanks again,
> Adil

