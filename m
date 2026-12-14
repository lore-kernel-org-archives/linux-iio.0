Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221135;
	b=5IW5Pui/iBy5fIDJ/4L9y03uOBpJNYXuG2sWvkVYj6qYYS2EA/khLdB8CqzThMGfD5vl
	 2W1vILTfO2S6DMOzXK9b/FuA/h62K3uTwMrAhbgeVlPFRT3VBxkyiQnNYubxJZNHBmT0O
	 wQVY44+iZe7C0LwiwBNq03FlHdF7eXqX5NwFCLc+2Ftva12mqZzgU7SAUUQZI/B2XMl/D
	 x4Hn+TWwfYimkyKW+vnk95bv51+lp7BjxQyIfrN9PZ05aIqVKwtytymcwNv4f+6yWi9Z6
	 L0LU7QHIBMbOBNBTgosk+gyZ2X1CcNv/lp8OkQTYo2NdhXfCWH1OGr57+usaotZI40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MJ7RArNMYTfvGUbwuQfNqxI4emG/gvMoXaNt3DA3eZE=;
	b=anEhzt7Xs6d1+QXvs5J9xV9z74cLBovfAYaGNAtp2bCxyGae4J0bWRxIG3F9lqlsmzmO
	 vcrpHHWkT312QE1jQmmLApv9/Kv/ui8GY6KUoCIgfQXQcO9lu4rM3BcfiqNUv2L4c+pdJ
	 o8tsK0zaFyuuFuV9R7X+Iz5TeWA+dKnn3qLfU0qXLpwl/t4vEif2oXDZ1bS1RK9naficE
	 WGRnuYM/ROri35YXw5b9XIH3TSsseeJpVAU3++HMNc+JajnZ2/EGCf7V/TuJoPxIYHG10
	 jVDB37TO9thRfToQG7hdjorF5JAPAWFlSwuk4KU2sDQYKC6DTpmaqSlDwwFHaFs2s9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WmKOfZL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94564606A31D;
	Mon, 14 Dec 2026 04:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmKOfZL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758D51F01563;
	Mon, 14 Dec 2026 04:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221135;
	bh=MJ7RArNMYTfvGUbwuQfNqxI4emG/gvMoXaNt3DA3eZE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WmKOfZL/52jUHAk2GYTv7RpTeP9Glq9UIECWRFshHki5xQH1y5hPwyG0jHJzLJE/W
	 H1EsfQZZFCN6xLoQR8T4sNQweUtEkkqo5BOhF2NyYCfTwvf0rys/xSxLwCWwURRVZ9
	 KQUX3buOe8ZOKXFr2qoNnLE8JjZZb0cGUZ0t2hEI4+mHm0FdjUw28LNbFecFT+QHs/
	 TKO0iEs5dojDrKyE27Xxl68hAcA5PjAGvPeMITPjQPssLvQxRrVPDSTrMNvbba04M8
	 BNto7y+xsaU8gaavSz2yL0m6qjuMk5P/dwTM4XVxwikct7tObj36mvfics5wCb+i2W
	 VB+ZmxAz7RtwQ==
Date: Mon, 14 Dec 2026 04:05:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Message-ID: <20261214040525.01282218@jic23-hlaptop>
In-Reply-To: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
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

On Mon, 07 Dec 2026 20:07:12 -0600
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
> with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
> with tunable filters and I/Q phase/offset trims, low and high band RF
> chains with filters and attenuators, a temperature sensor, and two
> lookup tables (LUTs) for fast switching of its settings.
https://sashiko.dev/#/patchset/20261207-admv1355-driver-v1-0-4d025b50725c%40analog.com
Lots for this one.

It may be getting a bit too paranoid about some of the recovery paths, but
otherwise seems like some good things to deal with in there.

Jonathan
