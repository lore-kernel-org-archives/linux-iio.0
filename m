Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445907;
	b=0jFBWYYpg1R38EvxozT6bik/QxTsD41PCFO3UGCwPgqsiWC3GeruP8mZFx1B9NGCYs4Y
	 P5//bHhgEb0tDLIlp5wJmhrVfWhQQ5poeElUq/po42fJ79iQeETNmi0Dw0awfmQrbf0UB
	 g0SE7TuFAgDaiL5IvQcguEJtoPjwSQkoh7DLlsRw7OW9g1ReO1aZrLbGJ9aimmDNYBnJZ
	 IkAGY4Lq8Q2cB1br59ngwqVciFOlV116koYSYmF+jWH7Gv3aQ5e4APqRt2I08Xy/FjcyY
	 u0F3fBygGHjj/DBbO6E+e3orHludL5IKsAIYzHFkcJwDMt074tFtqWnPHnfcRxqdXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ATOUTePkcs/+CmiqVhUVN3YbadCMpvF3e/3Z8w9yjLA=;
	b=28jZ+ZHpezWb9XK/FXGgqVj3QO8Vvbm4v+k0KRUcur3nL8dQM9Qlm3tQ87CL7KXwRZdj
	 5UEaEGDHMlmHL796j5tpM2ohQBO7P3hFRSHSwiBeI3u2PE6SYJIc6OZ/OgjCj+LMyD5w5
	 fL/N0TJ0TN6x/y84OceDYSiY4UA7Rt32juga/xG1BQgmXlqtW/aheDQU1PDK1lZEkvCvt
	 JBetU+aYWsuJLX6qpKbSM0/WEyjYNLzIwlKEhZ8QtxdQwu8Vuo4utsHXyUw5guB2jRtrK
	 h9KNmSjL2y+6zkb4TRKcWtSQ8ExRo6jleqqtrElraPaWvU8DJsfj1wWSd8yLnugz+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEC0nX9T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0214E606A31D;
	Wed, 16 Dec 2026 18:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEC0nX9T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3661F01562;
	Wed, 16 Dec 2026 18:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445906;
	bh=ATOUTePkcs/+CmiqVhUVN3YbadCMpvF3e/3Z8w9yjLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kEC0nX9T2K7iFRqjfk4IAU3vzRspJWqd0IFcWRQoOgUaJKI9HxnTBeY18sb577ytB
	 PAIuTLFiuaQilnUQmiQ8axuqtVOYgUmrqWI4eEko9VtSZMTorllX1z/pB/wr1lxvDy
	 jgvTbi2hUnS0hWZLc3ygLtgkS6/s8G/5r31Ib7WJKVymuFe7UtRoC3elha/Nj1fUYm
	 p/686eRcDU+cYhxyIZ0rvXm6VmNaRxqzz0ZSNzxw6JEmt7Quykgg+rORPODcRf+BH9
	 QutclxgRjt0gTMp7fDmZ30p7N9xWYlEOfzeA9229fJ5Qg3AuaZtOfHL0qlaBXxehbP
	 EfVUGtzqhCY6w==
Date: Wed, 16 Dec 2026 18:31:41 +0000
From: Conor Dooley <conor@kernel.org>
To: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Cc: biju.das.jz@bp.renesas.com, daniel.lezcano@kernel.org, tglx@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	geert+renesas@glider.be, magnus.damm@gmail.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
	cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L
 SoC
Message-ID: <20261216-phonebook-gibberish-b4af0c54fbf2@spud>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-2-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="8ZKqtYOz5mNfXWHq"
Content-Disposition: inline
In-Reply-To: <20261216143034.135345-2-ramesh.shanmugasundaram.vt@renesas.com>

--8ZKqtYOz5mNfXWHq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--8ZKqtYOz5mNfXWHq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLZDAAKCRB4tDGHoIJi
0h9kAQC3kDNB05LFEImo3wroknU0OaX0zGrawur/2wgG+lrlbwEArLWezqAndROi
XVZAomfcm23XCNSJeUK1DrzNHyXicgY=
=cyrU
-----END PGP SIGNATURE-----

--8ZKqtYOz5mNfXWHq--
