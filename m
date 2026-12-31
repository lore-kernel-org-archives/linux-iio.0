Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739305;
	b=W7BYZneUcVlUHQU+bWr1EAij2fKKQCZuFluqzGhcc9L9VruJF+pkxD6gyNAqHOU7QayW
	 0r7xjUflOfyMPvR9wsncoyYbnH/1NmTEed0J1GzgmP9xuwJ536NobbV92L3fWV3cC4bkV
	 Tddm1fUhgui5UHaSI5xzEuVbzt8sqBScq7hNt3jMniogVN5zYF1eM3/x+nvrtCFQ728HI
	 o9i0WkfPEdHFi8YiVWbWsoZZvR2B8ghsTb+6ZJHpdc8RAFCRAme+NwsoxJqCQQl5ZpMYN
	 BHmQF3zCBzngGmWtzaW6wIwUmOth/ZYKW+a6qXPTO+8f5NCdLA15kf729lssuvYK5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=izzj9fUCJUxYnyJVmVzexxRa9IkePjsvU0sPiEBpUDQ=;
	b=U7at0fexqvVFY9vCNTjtTKf9CyFQjlNKru5iW380CQB1S9GYBBmrLuAa4mB2c7nYH+BI
	 ruPHdCdUfzLneepk7oBz5t7R0YNwgn+mt7PRQOsUtFlQy7DCJBd+tN4FuMO7RArzSslBd
	 qa26ULMups7VW9mISCzY7NjvqNaVgevK+ImmSzOn/Eq96j2JyzSbabzpwDzo1lXKSJzxn
	 0St4ii8DDp1K6+/r1zdApvq3gpYDsQmRLiO6xIis1OKa2WRFjfZt0v9MWKhsvtYqtemYo
	 GgTSFHR+WCF7uLyZWJeqTEuorjp+l14i95sXMo895eyveM39oG1sBgcOMMuZHzd0zSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6DSYwJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC105606A31F;
	Thu, 31 Dec 2026 17:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6DSYwJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E741F000C4;
	Thu, 31 Dec 2026 17:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739304;
	bh=izzj9fUCJUxYnyJVmVzexxRa9IkePjsvU0sPiEBpUDQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q6DSYwJasbG8KydVS4W78XMdIR3sF+WeJb9kFRko9yM/qTp7kaogX53PQDLeGa+H1
	 aM2YBzmWJw2meUu/ORiwEpheOTYWifLIAMb+KbzUaUGWQ1Gby7EPPAGJLGotQ8+eG0
	 AykguMDe2nYKlLTeJh6d6CuHl2497Uui4PEwcMtwjqmu/AynLCCv1i5CDBkFtCWDaD
	 kZ3PlT/xI44oo0d4NEYPT3LehnVHiFuRgIzCKFTTd4bzlFJcqDQdpB4e9JOgT6BG1j
	 n8uW9ZfCD90IfaWaK9iYlq/eb/hWTsn7+U1PyHgK0AWeSkTZtUPWkU+cuA7nf4a7PM
	 DY8LQqqzLSs4A==
Date: Thu, 31 Dec 2026 17:48:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Luciano Nery <luciano@lucianonery.dev>, ariana.lazar@microchip.com,
 vidhu.linux@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: dac: mcp47feb02: fix powerdown state read back
 at probe
Message-ID: <20261231174816.2effb2f0@jic23-hlaptop>
In-Reply-To: <8d8bedd8-156f-487a-b42a-f236d97c8185@kernel.org>
References: <20261229231620.428139-1-luciano@lucianonery.dev>
	<8d8bedd8-156f-487a-b42a-f236d97c8185@kernel.org>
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

On Wed, 30 Dec 2026 09:52:32 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 30-Dec-26 0:16, Luciano Nery wrote:
> > At probe the driver reads the power-down bits of each channel, but it
> > derives the powerdown flag from the mode index, which is the register
> > value minus one. For a channel that is powered down with 1 kOhm to
> > ground, the default mode, the index is 0, so out_voltageY_powerdown reads
> > 0 although the output is off. This happens when the driver is bound again
> > while the chip keeps its state.
> > 
> > It can also happen on the first probe after power-on. store_eeprom saves
> > the power-down register too, and the datasheet (DS20005375A, section
> > 4.1.1) says that the nonvolatile configuration bits are latched into the
> > volatile ones at power-on. Probe then reads 1 for a channel that was
> > stored while powered down with 1 kOhm to ground.
> > 
> > Use the register value instead.
> > 
> > Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> > ---  
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> 

Applied to the fixes-togreg branch of iio.git.
