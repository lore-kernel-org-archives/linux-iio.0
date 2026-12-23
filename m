Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014163;
	b=cy31DcG/LrmNDQtFJw75KsvYACZJmLPdB92brBUVjBH9EYHPvp8q7Jg1mGXHL6z39YTs
	 WEZ1gWXhmcIwnUAelt739FbMgQ9bbfVktvYGHRNxAdp8tLcs0RGSa9p6ZmvMxUJ1fOkt7
	 cvPq0P9s7fk4ltND6+MXjVztvm5K3JLeqmKj9Ya1jEQW0WvT8tmXt82uDFHwBClFK7DwK
	 TMSSB7h6bYVHShT/WYHoVHbnFqJCvcE6sgX6PvqhpIt77PjbiBzSH9Y9yVFlFMKFsp4PJ
	 Ldk9IJd4NI0AGV9/9YpO5R1QDue1q+qrZo+Sb53S3K/Bqr+h5asE4th9QC9jLjs6vMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QNW+WXFJWbhPXzMpavE4sU7jZNIIS39ywhWyzIUz0G0=;
	b=lb8JK9QgP6TH1aSpTizLJbisFhrfok36HWBQX8ohl9yvn7tjmr010XaHgsmfjlLFCd/z
	 167XU1xOA7YeAaDQ1getHXhm53FEsyK9AMnK87lgZtd1jwBz03/rbg9SKBPiuQmuYHJKm
	 ROFrHo6Pi4uP3+Z/qoq+xXhMnVxqjD88Lc56zO/tjGpCGMX+TtklJjh/RXeABIzaN0ujJ
	 5JQUfOuvxB7NzNSygFnTnwLIxVnoKcnkjrcj3pzSpNOO3KHLT69BTnbOm1vrnld4snK+i
	 jyiKWy/iQQ5IuqHVNmBpzf8Ed1PulicW+sHomCWNKkumpSCBNDEiw02frbB4/v2tjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWZXtMkI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A8E606A31A;
	Wed, 23 Dec 2026 08:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWZXtMkI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D0E1F000D9;
	Wed, 23 Dec 2026 08:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014162;
	bh=QNW+WXFJWbhPXzMpavE4sU7jZNIIS39ywhWyzIUz0G0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZWZXtMkIVu4DIhizKde3JNOX1UQ65zf4MD4LFjfU3WKizm+Lo01spMR5noDe6gbr1
	 f68R9awuG3zAiM8L9V9By1ElF+ta3b3W1/B0Xl+PooGovahK0tt/aQgXdLnpHRNdUP
	 NsrPS4f2/O4TQRhC1Hu5fyF1/DhEn65Ri6MiG+lOsMfmolpRlMrL9fnyGk7MRdAZ4H
	 D2wXwwg7vB8qmUrexYWI6nEgOGY/fSutCGmOMZq+OtecwsLyFUJk55zb3kdBQU+OGB
	 SxuvcPisbBuQvJdsmmQgDaQSrYNAy2U4pRPFUiKgTIJiq9eNeQrnJnjqEkVs/xS6J1
	 qze9a4RdLecOg==
Date: Wed, 23 Dec 2026 09:22:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org, 
	joshua.crofts1@gmail.com, u.kleine-koenig@baylibre.com, siratul.islam@linux.dev, 
	maxwell@maxwelld.cc, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com, akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <20261223-supportive-kind-bull-d1b080@quoll>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
 <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>

On Mon, Dec 21, 2026 at 04:47:17AM +0000, Akhilesh Patil wrote:
>  
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER

Fix this order while placing your new entry.

>  M:	Anshul Dalal <anshulusr@gmail.com>

Best regards,
Krzysztof

