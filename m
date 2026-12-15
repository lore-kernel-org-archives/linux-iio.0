Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294308;
	b=NbxYEpWtgwuae2qt3z0ux0I0cuA/YZTLLwL5rmj0NgmMJ0GC+Sslyo33XK43xmbsuKf9
	 FF9mvXfhxXVZDooE+U1THTHfQ5OE5EzQKg0cGqrtsnhVVj1ac4PtOQQwQIlp6ezYOzkzH
	 R2S2Sj/m3PdArCXCp3GKwFhipLjOPlNZOtddnlmsshityWCcX/UtJPVlrxwCcJIeIvVRO
	 Ij641WpuIiBfy4CDPoLB4B5DCWKZjjrOukefkLbr3hF4DNOZYkH/r+sPGbZJJoAt1vSn2
	 pTatJxi6G+M1qA2zV+aZ6KRtVg79yxNw8d3qLlwMnmG+EN0h7xwSBk+SI7X4HuqD5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294308;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7m7K2YLAdxKhhj3Zg7JYEgjzVuo8QXw8peM2yPfDZEo=;
	b=ZL87ftwLceLTMZl7a0WMcbgQcWdJgrQMkZ7HfZny1B10u/a5G4H4vGSCSEZWjw/+oEpd
	 DwkmfEdCjlrzLda5cxklKx0dhwIx0djNOS8r2HTiS02DzEDVgdzB4MllmftXPzg4cy1cw
	 o+c1vq/8upDOQW3OWjLguzvJ+Qyk2SGEcIh2BMs1yqQlX+v+s5eNKjM64uuD0Ut/4fdDR
	 dBs5aes/Z2rIJgxVaGCPVqEHRrL43PsRZStYpLf0eif40J9KLUA3Cy8FzXwW6SdOb5vX9
	 L1eEX+n5LLu6YVmmOKQK1zNuyGXxcPXo1N/dATq0QnSh2A+qlhJYeAGgr5aZ2IRtETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHL71c4F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F099606A31D;
	Tue, 15 Dec 2026 00:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHL71c4F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBED01F00936;
	Tue, 15 Dec 2026 00:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294308;
	bh=7m7K2YLAdxKhhj3Zg7JYEgjzVuo8QXw8peM2yPfDZEo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nHL71c4FurPKaql2rWA23BITXeEqjCniH9jGDYcBlBr2clu8HTiXvLOgX34b2L+HG
	 UFRMtNZCt4BIjkI9fWheMJjH/kUvQzdyE5V2TqimQm9o0Nwh6ZXHp8PHVkGkSsV25e
	 J68h36uvoyIw2+u2MdwHTxXAupfMqIg6lD5D20dB0QuJcyWWc5PN2iG5Gbfa0etssO
	 kVXhNs0sRt65WveOhL5iNwK8e+Pve6FZeyjV0QLOCj0R2gXdnjPRyYcdWRldKSOPsp
	 f1R48kenbaaP9ZYr8PcVxOO1noX4qTLgrRo43c+KqSrm7hj9kVoBz0t9uhvMt1qRmg
	 AIEyRWN/wwYxQ==
Date: Tue, 15 Dec 2026 00:25:02 +0000
From: Conor Dooley <conor@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261215-deviation-yam-4234f4e903b4@spud>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>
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
	protocol="application/pgp-signature"; boundary="+jCWJeZY3saj2Nlf"
Content-Disposition: inline
In-Reply-To: <aacf4b0bcbf9aa91dc6b7348dead329503052c6b.1796958812.git.akhilesh.patil@linux.dev>

--+jCWJeZY3saj2Nlf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Other than Jonathan's comments,
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: changes-requested

--+jCWJeZY3saj2Nlf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCI3gAKCRB4tDGHoIJi
0hdUAQDGJ0n/DHrkHRY3bNyuIJZdn6ToKvGl6nw5Ng8f6PjqQQD/XcTKx/RoPd/O
nDlytUH8tM/Xq5s5vK4eefe5UNL7GQE=
=Pthe
-----END PGP SIGNATURE-----

--+jCWJeZY3saj2Nlf--
