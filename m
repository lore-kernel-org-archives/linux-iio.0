Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896762;
	b=4ZqD+klabUl3iKtfhZu89uHStnmtZuBODZZXJiNmN5iYC/M235cO3tiaFL8T8SkNf8eI
	 05jcW4Dhsp+H45BKBmzPCT5lDocfC6r/XZtex/uUy2CAoct7l5sSGsqy4+g9KJHUUy259
	 9wTTmbW5R0MDl59//vc3Jw2hAmv/AergxUQrzHYte81psELJOSV4U+HiIOs5bf6/QjEzK
	 iZUYI0T1pLNVGwWjAkajoUvdDaadYDd0QpmctnITN7Ycr9/cQm5LsLj0og5C34HpaRBHU
	 oOX5bYOmlTe6x590AA+DgoEK5woX8UCMXDM3odwKDuc8ja88DGn3VSfrlBf60ReXqmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oe0glmVjOHfyHEyFcpknuv6TxRHUTD675oVCgsWYkUY=;
	b=GrxsDkTeG2IBSFqnSLNnN46ccsSyoFyKBOG9KZNgk0X4i7SkSfLkUNa3yyq9TIDxgFqU
	 AUVBqCXvQq3TG0CzSkoJRRwkpSB9x4KzVOidjEUIj+vAL5d2BzZJjdXe0i+LT6OhXYbsk
	 8gUzPG7+v61nTV5KedO57V0viy2z5S8COYRf3Bq1T6dz5Zgo6vDpNQ5em2K6tVz9VXGeh
	 BCP13DVQ14oWePYjyHgSttepYJ/7SjMS0cpPIPurvDaqzcTt8zBFxw+d2Zwt69oHX9mSz
	 NLe4tzZA8ZwhEDfG+lo/3BeRaw4Pam8G2HK+MTWmpMPdyMSeIUwts2uP3lNXmRpnWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmiNks8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53A6606A31C;
	Sat, 28 Nov 2026 20:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmiNks8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 837E71F000C1;
	Sat, 28 Nov 2026 20:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795896762;
	bh=oe0glmVjOHfyHEyFcpknuv6TxRHUTD675oVCgsWYkUY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LmiNks8pXR4Ku/jPmK1yPX9fS7h6j4rx5HXbSdidBm5Ot1mzXvUAXWr07YlCO5gku
	 QS1g8Xlu5l0NsrbnEeFySxRMKoWGpvaRUpbbStCPuAjNvF/qbGPlaHWgi4le/Gg5a7
	 WKD+BTTYlDqIkcA08NlJFEwwwcWVJtQm9uITyOciqfJGL5iWmYj1JC9SRJ16aJsH6s
	 v5wLHsfO/lLWf58CJj9CyFVb18zqasfDARmD74OtJA3dHaHUCK7lKEI0itP0sAyQNB
	 6chN6lIceNHGruSEEH2SOcisMaCWIa9QmsomQRnj9vTsMujW7+gIQ9Z637/UK6IN3p
	 IxWAEe4nKKMEw==
Date: Sat, 28 Nov 2026 20:12:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Gerard Marull-Paretas <gerard@teslabs.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Frank Li <Frank.li@nxp.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] iio: magnetometer: mmc5633: Add mount matrix
 support
Message-ID: <20261128201234.17b2a178@jic23-hlaptop>
In-Reply-To: <awVpcYkY-qXwn6bi@ashevche-desk.local>
References: <20261124094632.8879-1-gerard@teslabs.com>
	<20261124094632.8879-5-gerard@teslabs.com>
	<awVpcYkY-qXwn6bi@ashevche-desk.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Tue, 24 Nov 2026 12:39:45 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Tue, Nov 24, 2026 at 10:46:32AM +0100, Gerard Marull-Paretas wrote:
> > Read the mount matrix from the firmware and expose it, so that user
> > space can account for how the sensor is oriented on the board.  
> 
> ...
> 
> >  	fsleep(MMC5633_POWER_ON_US);
> >  
> > +	ret = iio_read_mount_matrix(dev, &data->orientation);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");  
> 
> Thinking about this more, maybe slightly better to check it before touching
> the regulators? No need to resend until specifically asked, let's wait what
> Jonathan says about this.
> 
It is only going to fail if we have corrupted DT so I don't think it really matters
much.  It is always nice to get failure cases out of the way if we can detect
them early though so if respinning move it up as Andy suggests - otherwise don't
bother.

This series looks fine to me. I'm just waiting on a dt review.

Jonathan


