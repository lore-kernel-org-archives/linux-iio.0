Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740862;
	b=PvsG4rvF71qU0o7/8u5fAHChxq5XRhhQsE0LNJdoMKDPkL2ZEcZVM2KW5+HUyGDO7/gO
	 a/BU2r2Q8Odhqij+ti0TFrbKBRALz7hItYt36NADIowA06f5ES7zFpAyPOlKIIK+BwAgD
	 uY2wWUWIuQ94nPFj9FqXHxfV8sU6qPcKvNtGoALCPB/NhBgwDWgVek0k5aSNQ7vZesJRB
	 efvE1x5pn2zXD1enwjd9PM+JdAog4qnMEc62e9Vzq+26h4/mmA9LlmWc0/saemyX6E60D
	 asoHLVLPQzT6hleFSStmZSDDl8mQQCMMIeLqOWdMzGQlY9jWExKcUqVZUfLt8jmDn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Z9EOY8DKiuUnklAK+C9OoLWMASNOeXRED80jsJYPr0=;
	b=2YfzS80mraIk5rFnE9E9ccnpW1ijMWb1Csy4nn+cAXH5kjQb4Jc6jP17STci5HTzBbUE
	 G5GcvAtepic1FJiM7VYOdDmoqFuDOsIMrxkwD+79DfVt7CaKOmdV2Y3pdLCNNLQbGa0dC
	 4YXVl76jdqoRr8rUuc34kVF3qxEEQniaXRzMYWsQmIu2JUMrVRn6I4ozY8nGWy6TkKjOI
	 G6O2RH0VJqISE1zRnKFxkrGm+J4fuPT0qnIzMpC5k0KctMDbM/2oS7IWkLBVy/mbly0UH
	 n5UDK8PkI/lGpnpBKZaz1Mo2PYc5piR8KFTdWGD7TfylDeJmlMA1EStk3UJtwUrM3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQRY2wA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB0D606A31F;
	Thu, 31 Dec 2026 18:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQRY2wA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6331F000CA;
	Thu, 31 Dec 2026 18:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740862;
	bh=1Z9EOY8DKiuUnklAK+C9OoLWMASNOeXRED80jsJYPr0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lQRY2wA7QLDvF5GqGfv3BtkX/+PGIxjZvCAYkJQMcdMUJY94iEYnwaqkrcSnlS1QP
	 Ozsh/nL5A1G9gR27ksJcIfmtwNP1Z90ofWwjF+ihysa958tWTCkEKiCN6WcZGr2+rp
	 SlqSZaa092NJmhlJYYIiZl/zXicR3wakuqtSMVCMFie58gGUGOK2SqfIzuh+QXp70n
	 iumlqa80aSeEnCqzECcWIP4PqR4cvyzYClfebVFRJLQloKXe+9xQuu/Nu7STtj+quJ
	 bVGBrDUQxCmsS0qCEa/nnutvkLyPNGvhG18EOEy3OVXZ+eojFR43Lhm0cZZXBdqtR2
	 Vxc1j3YBuaDHA==
Date: Thu, 31 Dec 2026 18:14:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux@analog.com>,
 <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
 <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 5/5] iio: adc: Add support for ADA4355 and similar
 ADCs
Message-ID: <20261231181412.4c4a5083@jic23-hlaptop>
In-Reply-To: <1090e6ba282b2244e70fdca9cde3493ec0a51e4f.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
	<1090e6ba282b2244e70fdca9cde3493ec0a51e4f.1798572990.git.marcelo.schmitt@analog.com>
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

On Tue, 29 Dec 2026 16:45:04 -0300
Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:

> The ADA4355 and AD4356 are 14-bit, 125 MSPS, analog-to-digital converters
> with integrated analog front-end. These chips can be embedded in different
> applications and mainly operate as programmable transimpedance, current to
> bits receiver micro modules. Device configuration is made over SPI while
> conversion data is streamed over a serial LVDS interface handled by an IIO
> backend.
> 
> Add an IIO device driver for ADA4355 and similar designs, providing device
> configuration, debugfs register access and buffered captures through the
> IIO backend framework.
> 
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>

As mentioned, sashiko has a bunch of feedback on this patch.
I'll assume you'll come back with a v5 addressing it or reply here to say
why sashiko is wrong.  I took a quick look and didn't spot anything to add
to that stuff.  Sashiko seems to have done a particularly good job on 
spotting subtle things like excessive checks for gpios being there etc.

Thanks,

Jonathan

