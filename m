Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641741;
	b=jsc46Z7qYp2wbWD+lfB0WF3DT71jLXUnTEeMDw0iINjS7ZMfV7sCxoQrdxkx3qq0H5Ms
	 Eu0te5EHSFsNUYg403vqLm+RGknjb3S31dej0vs6i2Te2KpVZvSwqF+9Noj4hEAin8/BH
	 861Cg6izFe6bAVYoWuCFFqMtjJFwYVXMGOM56cc7ID5p80ge3kuewCMQQPfvmpjIjwYuG
	 uUGOR23GGSJlYDP8U6Q4O+EbWk1PsAIvknRfk6+8RozuloDvCTPlE0Bmx/ks7RallYL8z
	 Hxc339TuJIinV2J6IwULqcmFSMIESp5xiWJ9ne1qk4VLjXclYb3v/eh4tDjnRhFHfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641741;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X0dq3EdEhFyCTY/ez1R7piUe86ee0ZpVK5j5fAWJYxc=;
	b=i6OlmPbljgDOpzasJZEHcbTCiaeWyV3+puJUdg4rJnqhdpDl4gj2wSzVZQEep4MY4Pk+
	 D1gRO8BmnElRRsjuzGEAaO1Xim1UycqWaCgai0/agBGHo6Uf26+lp/3vFDTj6JoB6i0XZ
	 P2tG+h1zhiBo72LkaZGaGViQ7UNuUhnS6O6j9Dn+pvl1Ac//IbVzfPQWO+HoVgNwzkH6i
	 gnFUFwAwpn29kI2zYoJoFRzG/8wHvhj0mTDHqFBwHwCmwr26C6wSdpm0R9NXSQADPEpzs
	 fw9rVPuVsoYE8j5/ViBMjKBJrpWl11cM7C63Rh+bKReupQefHCPpTq6eOvo9RBVzHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIm36VYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1059606A683;
	Wed, 30 Dec 2026 14:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIm36VYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404801F000D9;
	Wed, 30 Dec 2026 14:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641740;
	bh=X0dq3EdEhFyCTY/ez1R7piUe86ee0ZpVK5j5fAWJYxc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dIm36VYzyTkHjtbLCTB9v7b0DWty2NcAViuUoAqn+0NPfvphaSGKGrxDIzI4aEo9k
	 kOchc8K0VoBAQqh1Svq5A9UdUYU0BKfrExEmzUzGscW4W9gc5jI7IfpzX8vDzXptwh
	 y2i3VsUk7jNJx8JEdjgu8osIbMm2w36XatLWDVFbiYQ4bHyO6JqFbDUUyM3TbglOuW
	 VL6E7Q0pNO/hS1OXc1J09Ug6nQcoymTA+lYBms+sTRqI0yzCCRGCiyd1mtpTdIx+7g
	 5VcPsgp83Hw1O7ZTkNoAGSIBLrtyNrIvCFqolTkbqMwGYm/bFovb0ofX+wUX6v94fX
	 iEW4SQ4egYJzw==
Date: Wed, 30 Dec 2026 14:42:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Vaibhav Chahar <vaibhav.chahar26@gmail.com>, Marius Cristea
 <marius.cristea@microchip.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Pass new oversampling index into
 FIELD_PREP()
Message-ID: <20261230144212.0ab86f9b@jic23-hlaptop>
In-Reply-To: <CAHp75VcSN647rBdviFfWFcYuJWjPBU6M1Ug41RsR7byW=+kFjA@mail.gmail.com>
References: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
	<CAHp75VcSN647rBdviFfWFcYuJWjPBU6M1Ug41RsR7byW=+kFjA@mail.gmail.com>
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

On Tue, 15 Dec 2026 13:58:04 +0200
Andy Shevchenko <andy.shevchenko@gmail.com> wrote:

> On Tue, Dec 15, 2026 at 1:44=E2=80=AFPM Vaibhav Chahar
> <vaibhav.chahar26@gmail.com> wrote:
> >
> > In mcp3564_write_raw(), the IIO_CHAN_INFO_OVERSAMPLING_RATIO case
> > calculates the new oversampling index in tmp, but passes the old
> > cached value adc->oversampling into FIELD_PREP() when updating
> > MCP3564_CONFIG1_REG. On the next line, adc->oversampling is updated to
> > tmp, leaving the hardware in the previous state.
> >
> > Pass tmp instead of adc->oversampling to FIELD_PREP() so the hardware
> > register matches the cached state. =20
>=20
> Looks legit to me. FWIW,
> Reviewed-by: Andy Shevchenko <andy@kernel.org>
>=20

Applied to the fixes-togreg branch of iio.git and marked for stable.

thanks,

Jonathan
