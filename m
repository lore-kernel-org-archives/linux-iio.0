Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361965;
	b=cjEoGEkxNyixGZunz50d4UfqhGVDjtZMRYh1DL4ZK70Bt2UFvgT50bGv8odohIP6M3r5
	 Y61lJHqkiuxjGmzQCTw7fZe9fNcFx8tI8XUVvTXgNbClwAVRMz8VJ7njHgm62nl6y7PF+
	 V+j/tRdaBbWmPQXAfZk3UsgbNMo2VLxB7SUBagmPFPIXgfY0mDxrwa5VbsyEh8m08WkpE
	 tUEdzJBN/+RoDRrWLFe/rh5j6qckxlajodKtfY9SMaFYo863De0qU+Ul9ZdMcvIpsXDwr
	 ddMyKOiOfLPhzf7mAg9ok8fTfbV0AFrBkMcN24Kd5i3B1sxUZj16Ijwavihd1eNAOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361965;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t5uWmupkOHxgz6GC9TRB1sg86x3WN3Se5fPUrBsIu5U=;
	b=QP4DO+/Lmhl/Dxow2RjVkveZ7aX8CS/8ryFHXcx80rx7U2rOx8JR/QkBSDcDPZjGFcHQ
	 63Tbkev2/kVI6+mxOXgHtptydZqylx2tmtnYTKAoGu5y49Jq/JGOArI7QOnwr4YgquqiG
	 7yzNNrPZqTZAoLZM0wQkB8cK382oUNm6nBXE62WRKYt9K3HTeMSIvSUbEf0Djdmymp6op
	 8zmv5aDSF2a7fHpKALmjoYemu33IFDQ5jGGmLi+g2HbuIJzXZTZxKT9uY8nM/ZYvAv4No
	 Y1UQB9eOEJWDRTEI6XeEN7bLjWuXQHAoXkA7aIPfLvrdb+bXVlhY1VblwBufbLhBcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHa3dtQm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12B6606A31D;
	Tue, 15 Dec 2026 19:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHa3dtQm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953861F00936;
	Tue, 15 Dec 2026 19:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361965;
	bh=t5uWmupkOHxgz6GC9TRB1sg86x3WN3Se5fPUrBsIu5U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FHa3dtQmW86wHOlEw2895gsXGQ8ipfU/odsPZmxnWRsSlz/KfXswYo6BqStM3Gf3d
	 xnu1AMTToCE+SmlQZ2uop+LqhajoTewX7AqgoJQ4ItZOy/l6NMhYDUrplQLv997mSO
	 OhQNyjlozdoFKy7cmlssKzzv+G8Tj0U9WPwKa2DEURPvwKGchM8XL5GWmVhEk0GAdq
	 sJdYz/3lly8k1zoDjak6yWk5SyNOJXC7ati2VsCVWF5iDEEcBa6+TdDkC/qdbvbhgE
	 YjI5lh2jZNn1WCUOFjuaG3bmw3JBehu+wCu9NI2iBnonU36Wd5ISpAclO4ib0jJVH/
	 GmQ+dj0kiU9TA==
Date: Tue, 15 Dec 2026 19:12:39 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
Message-ID: <20261215-repeater-operator-d122b32bbe6d@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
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
	protocol="application/pgp-signature"; boundary="zVw2fo7QQHW1oRRl"
Content-Disposition: inline
In-Reply-To: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>

--zVw2fo7QQHW1oRRl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--zVw2fo7QQHW1oRRl
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGRJwAKCRB4tDGHoIJi
0tKUAP4uOqfJntcoqOBGvfaJaQwbSE5QHseZ7HagSvSbUTQfwgEAv3hJYUFyUu+w
jYsGU4eE172EhaIIiN6qhnxLJVYjrwU=
=JHIE
-----END PGP SIGNATURE-----

--zVw2fo7QQHW1oRRl--
