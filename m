Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221372;
	b=wiFbD3KYAJ/LQI/rnthN22v3R8JHwhiNFv/KEN2lljrGJjxUtMR0mcRo9iZm2TqZ6qQg
	 fHFB4TygWyu5H+DC40FXl0Ue2UDIe0yuglmloam/8yxNIYWdPoGBoTxMitHn7Zie7pVHy
	 mGL5ijoyJin8aSzja54H7RniuN4W+ta5lTS+geO7JBZ+5fDJzdjnYhKU1bwd2yuWl9wP/
	 OlzIZZQPWHnyhSjEWTPW7/fq5Gl3P7/lGWYN20tHba6yDm4OcIabasROLbntfOaCOgHWV
	 h+8qHKKoCk7ozULavAYF/VRh/mn7JbdsF7931CCLSjew0fiT8htKDYke0pZtOVrMzzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221372;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7PIykMAZanAwklSmp2owx4CwFFhOiP8KAOKLBJk/gM4=;
	b=mG8G445112GrduyY1LhurqyPJP4pM+hA5uaYdzjlk2rIT0a3v2GD+Z8cOGXpzhDLREBc
	 JVNs73M4tH5ev+TYvZUW2Gp04Wj9Bo2Qs5WqInhFS0Cl7XTGi8WD5cuZsfqmw2bkE/sWx
	 Z3UmyGTXg83azYknwINc/3KLRx8NHoRjOhWjH+9NnleUz88VtKIMVvuvZtK1k71+AMTZA
	 eqPAVPbaJ0eK8XFBUJqZL+wpHIZG+b23VutbskHwsoN7qZ2o7tWVihGrcXqkl3HU9XPEh
	 jV/Bfpm5pLVgScHsNPFS5inRuvl4H+3mnL5mu+NSZbAVmm1ln7FSwIPuQ3kMUUkc0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2DN2O2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B771606A31D;
	Mon, 14 Dec 2026 04:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2DN2O2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69BDF1F00936;
	Mon, 14 Dec 2026 04:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221371;
	bh=7PIykMAZanAwklSmp2owx4CwFFhOiP8KAOKLBJk/gM4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=o2DN2O2C6hylt07uHwyvphNPtX0BXGQPcumw60dh5zBwcDWjJL2eJeeuQPjk7Ez3a
	 M1HyVS3G7XCSrFbIknf8e/4csqsaze7rUnvgv4DV6o/C521u/tzLQdaRtbhQ3Ld5Qy
	 AmFyHFhYvNtzfjY1v1FsrbSkOkMg5NEgSlavoYD0kl8R9woNDLdYjz1LCvRS9SdtX9
	 Syua1tFJAUbzXqWryYAupVFkbg2RhhtpLooFThkshbCSz8WYUZvIKJ3bxMHzf3uCk9
	 3yKx5aRyj71uBgY2eEGzgcLszgUF08kDJ0clIMRVxuLCrJ/U4ykBEL7h0e6WX0vCEr
	 K8/1pDXMeuR9Q==
Date: Mon, 14 Dec 2026 04:09:25 +0000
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
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261214040925.76a2ee13@jic23-hlaptop>
In-Reply-To: <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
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




> diff --git a/MAINTAINERS b/MAINTAINERS
> index d748974b429f..f3b41fd3ec0b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1926,6 +1926,13 @@ W:	https://ez.analog.com/linux-software-drivers
>  F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1014.yaml
>  F:	drivers/iio/frequency/admv1014.c
>  
> +ANALOG DEVICES INC ADMV1355 DRIVER
> +M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
> +L:	linux-iio@vger.kernel.org

Drop the list.  These are going away in individual entrees just
as soon as I pick up the patch from the list.  Let us not introduce more
to clean up.

> +S:	Supported
> +W:	https://ez.analog.com/linux-software-drivers
> +F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> +
>  ANALOG DEVICES INC ADMV8818 DRIVER
>  M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
>  L:	linux-iio@vger.kernel.org
> 

