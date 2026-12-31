Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739406;
	b=qkrNdHneV1uZ4X1aSHuauhwEEfxfgoBzsSsLwfBKRZz9A/MEL58jlzGTNhrAJBzZYhCI
	 lIyClDAtqPABA8vSp0/GWlsSmmL529UbHBwTPr+2xPB8QN3OUHeBY+4PUMPEqChf6c9Yr
	 DmDpHNBfHbFp9CLqc0e3rnCb2zjqIIZEnb74vS24S/bQbRb8j8jbIZPVHL7FJw2/2S96g
	 Wemqyl4LLcaQEEgBFa5Sdl3T1Et94UEiPIinQtuW5m/5vaPjs23kqLqXAoYMYnENdqpnH
	 5lCyIHi+a/nWpoeQlMoJVw7OAmxwqPU9CWdW1sgZOawnfSWGX1vtcNp53f3vUHjjnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=teB8uxAnyOhNjiwYSbUBiEpjlii8+5sQtlX/vINxQNg=;
	b=KhoD5KPgHJidNGZ5W3EDCkEL/O4N4+KeKBgGj52grjtGHIs3eHseP68OYqG4+vCs+wwv
	 /5xWTlk//5iTiDAiRsV/Ukp5/edpMbWoei1Nd4eHgYS8ZRk7wsepasTVF+cC7+CCOP9Ri
	 quBCnS2qbU/y2DD5u448ieoz7mCRDD+LZ3uVgmTY8QpUeZzOGOMaonFaaV97b/6GjtJxM
	 Q15EF0ectXeUTQ9KqxGtREIK4YGx8qTD4U9NJchvf+aRCig6vMZwRr+JfIhRMGY82Lo6O
	 34LKP0y1u9EbfUusaFv8xiRoHjQXL/P1q2qF+YThGaTdZs8Z04bri8aZfbJnudpOvew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h625fx3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DE6606A68A
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h625fx3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C261F000CA;
	Thu, 31 Dec 2026 17:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739405;
	bh=teB8uxAnyOhNjiwYSbUBiEpjlii8+5sQtlX/vINxQNg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h625fx3X9PCXiGFnDwtQtm/NNrSmK34IU9UB6kw+wTnXNIj7N1CiuZKt34s9oEwZW
	 UWvLJeQDyynI85Pja3bjauuixEdN//ULxe/n1MFOrFYv+gCLnQ3eM28hERP+KNh7ti
	 1gOXh+Cp12xOogSeUejXyER1ueo/0thfb8Y3XqBoYAT6qoSXcod0iWTXAzBxhMRYlM
	 Neo4SNpmZgFO7tDUndFGc+N6uCbSHFFyfcOsuDOw4+/CStYQfW/fGxS98czj2lHhxp
	 4Gc8UlsbzpXnedtWAgn6E/Ap19byBogX6XU8h0AakTWza885TRhaAgoonPtrYNV6Vu
	 k+9IbDZIJJPaw==
Date: Thu, 31 Dec 2026 17:49:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>, andy@kernel.org,
 dlechner@baylibre.com, linux-iio@vger.kernel.org, nuno.sa@analog.com
Subject: Re: [PATCH v8] iio: light: apds9960: Use modern guard wrappers for
 locking
Message-ID: <20261231174958.1e46bdb6@jic23-hlaptop>
In-Reply-To: <b5fb1fe4-75a0-4714-ad39-0e4006e954c8@kernel.org>
References: <20261229223230.1649892-1-Pavel.Ponomariov@de.bosch.com>
	<b5fb1fe4-75a0-4714-ad39-0e4006e954c8@kernel.org>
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

On Wed, 30 Dec 2026 16:29:17 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 29-Dec-26 23:32, Ponomariov Pavel wrote:
> > Replace manual mutex_lock() and mutex_unlock() calls with modern guard()
> > macro. This simplifies the execution pathways, makes
> > the code cleaner, and prevents potential resource leaks by ensuring locks
> > are automatically released when exiting the scope.
> > 
> > Signed-off-by: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
> > ---  
> 
> Looks fine now.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied.

Thanks,

Jonathan
