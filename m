Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635580;
	b=nUW49FKhQm2kJXu5OYYcPyM0wkAoEK9r7+uZQeNr1pNB5PjL9ZmY53G/eMouPLJykkQ4
	 STzM3vEppCUEFd1dEqpu7ktKJBzYE3fA6tTl3QYKEa76T2RNX0FWdOoIDcnqs7gBypk2R
	 /tSnWSacfsqqdrHTEj2CRMW6RScptlJvWE/SAPT8IKmqA0om/VauxAfHJDcbO70oQH1B7
	 98kwXkuuQGLJqqBb4SrSkKWT5JvUd3skJbHaYN7gFpvpYfqbhbTkGp9GxC+8YPDqpa8BE
	 CLsYb49vbrKl6vRVObQlQGT5JHqDMC8wQOBaSE9X+gnMNA1LntGetThsSVEyvRXdopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3QSqiGr4xRCKC6xgx1ROFJA3e7HHBhQnt8R7okOnQrQ=;
	b=OY6h3PKGgM45rBlKmna2F9o+wN4FuM1ZQfSzvBIaVQ6X6KTyi5fgfECFOjFXZc9p61dL
	 r1+tziGEWchww5su3mq3t8nsBvq1yXbpfHvGNgy3kE+n5Q9QA+87D1tEBx8Llyd6aeNhw
	 9b8WhjfbfmMsl0D8Ica/qALK+eqd4BpHegRy2mJI3PJ+WNi5ghTDdarKQQtCUHn2I/wrc
	 6RNej62BC/zWBP0g7qHIGd/zEe8n9lopqO9cAmV99lp0GO9QZXxchEqy8C4NKnzNyw7+u
	 MqnjVKBpa+MV1SQPGwDycjOI+NTPfdlQF+TS052IaNs4DHfeywStTa+Oa7Gk0zLfdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InidWMfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1E3606A683;
	Wed, 30 Dec 2026 12:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InidWMfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBCE1F000DB;
	Wed, 30 Dec 2026 12:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635580;
	bh=3QSqiGr4xRCKC6xgx1ROFJA3e7HHBhQnt8R7okOnQrQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=InidWMfWY7KHTsmNvfLKnZY5s04q0KKs3hgHWMTGraXZmZaHpMa7xGSsbQjk46VKb
	 5hddpZ9WarTlXIwOiGJ835q/HuMQZq+Ve8I+JbUSqR1Vm6p+Y0XKnR5+nE6M7lGps6
	 k9xbEDV0XqkcbA/BoMCE5u5f740AQm4Vd9ilrbAYxyp27iuQi5WKqorLrLpZrSGl3I
	 NxcwQdevjFJR/4MOsA1yRvvu9PXS6hNiSaZ8/PrXW5JJwYQgU6sHDhIsegdxhefoUU
	 RXnDX5Owr7bZVqAssa/govFzTOoA8GtoIwbn+9J5l1Er9U3FBYa62HikAp87a8XI6g
	 vrwxUx/0lFl4w==
Date: Wed, 30 Dec 2026 12:59:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Chi-Wen Weng <cwweng.linux@gmail.com>, andy@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, benato.denis96@gmail.com,
 siratul.islam@linux.dev, linux-iio@vger.kernel.org, cwweng@nuvoton.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: trigger: Zero-initialize the pollfunc
Message-ID: <20261230125931.387c1621@jic23-hlaptop>
In-Reply-To: <70bb8d47-df23-4ceb-bb27-7c354c2e2aa9@kernel.org>
References: <20261214025707.2593757-1-cwweng.linux@gmail.com>
	<70bb8d47-df23-4ceb-bb27-7c354c2e2aa9@kernel.org>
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

On Mon, 14 Dec 2026 10:41:03 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 14-Dec-26 3:57, Chi-Wen Weng wrote:
> > From: Chi-Wen Weng <cwweng@nuvoton.com>
> > 
> > The suspend and resume triggering helpers check whether pf->irq
> > is positive before operating on the associated IRQ.
> > 
> > However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> > the pollfunc is first attached to a trigger. Calling these helpers
> > before the first attachment may therefore operate on an invalid
> > or unrelated IRQ.
> > 
> > Use kzalloc_obj() to zero-initialize the pollfunc. This also avoids
> > potential exposure of uninitialized data if a driver uses
> > pf->timestamp without setting it first.
> > 
> > Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> > Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/  
> 
> The link should be removed.
> 
> Otherwise LGTM.
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied with link dropped to the fixes-togreg branch of iio.git

Thanks,

Jonathan
