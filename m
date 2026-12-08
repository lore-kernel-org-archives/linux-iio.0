Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753300;
	b=Dyazu7+Zbb69ffVcfEiCQhz+GizbsoIbjEgnOj0ONxZhjq6PBFM9Ap5i/fqF71+p2qi4
	 qH4ErBgfveWZjsPovuOL7ABHylfdHhhDekL6ryOcv7nW3VAYaQL2w9Bayvl6OaVMTTNXt
	 xgI7/VPFWdPo+1QZCs4zq9UiOWiscmlnGAJy7JXzyfp8kLcsRxCcJrSOO5Mw6muu0rDJA
	 RL7pBnzNRfrUnmwzCkrypdWQZSC2mbUUBuZKcjMzmzrEsutawsT7npQUNlFHjpRF3Gm+h
	 u9dyfnqCRwTrq1WeJjAQh3EWB8OHpz8W/F0GQKtqmMWfFLlkWrpecyxtmbJE9tLEWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753300;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CBQw+mv3zi6VnlMWRX5GK+FjCszTfTao8nijtKfY0Ms=;
	b=PgCv1ajJecoSqA/gJpPL7cOzr3DH/3rONv4YvioxZsEODD8kqSN6M5iFQJKrvhkecuaw
	 6SQ678ziwldBvfjse1vfBP5Q5M3pKTt8VZZhI6KFtbyaQMxkSnXdss9zdG2I2qvHwxp9s
	 8iEBKblyorrQZaSsnluB0rez9fIISOMecr4HDfxIM0RN0cSS2EdYpbwtaW7lV2IZeNQ1R
	 3cwkDTtWxdxNRIWmONIpUiAgLOQAZNph12E4RtBX9j6yC3Rasz96gyUqrJmh7J3SDmsTn
	 sB6dTgKQcRbHKfgmNiHgu8+UpT5zIs0q9Gbj/mJtgIAiiak9WBYBObQH4WJkQISVbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8o8P6tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6D8606A31D;
	Tue,  8 Dec 2026 18:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8o8P6tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5051F0092B;
	Tue,  8 Dec 2026 18:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753300;
	bh=CBQw+mv3zi6VnlMWRX5GK+FjCszTfTao8nijtKfY0Ms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=K8o8P6tMdsGMdcldof5x8rKi6K1tbwGhaLCkw1ZSsfoiGfMNzb5RJqOx+xsHxz9Ub
	 4wp0zwnrXxK3rc78WBbYUv1lZOoB6ddRB0TQpyNa5LO3faK7CC+EYelBTgmtORf9sH
	 23HjRzosoAMAeDvp3/cWxzIJ4UN280f6zvuf81J/dpz77NuuYhYnYtxiYt7P+V6Dm3
	 zgGiv6kfGZYyeIHJSDu/Pvn3DVN3gx6GAs9vgN1jFY626ExjmzjbXXXRWhP92F6xfc
	 xaiR7vu9SjE3+OKYV0C7V6lrFMYF9tiu5RLY6EUL/p4NiA7lBiR0pZlScDzLAp0fgF
	 +AaK02V3gXn3w==
Date: Tue, 8 Dec 2026 18:08:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andriy.shevchenko@intel.com>, David Lechner
 <dlechner@baylibre.com>, linux-arm-msm@vger.kernel.org,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg
 property in probe
Message-ID: <20261208180816.42e98b08@jic23-hlaptop>
In-Reply-To: <2f8d8810-5bbd-4f88-8619-340877a10f41@oss.qualcomm.com>
References: <cover.1796242847.git.lee@kernel.org>
	<d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
	<2f8d8810-5bbd-4f88-8619-340877a10f41@oss.qualcomm.com>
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

On Tue, 8 Dec 2026 14:26:58 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> On 12/3/2026 1:51 AM, Lee Jones wrote:
> > If a firmware node supplies an empty reg property,
> > device_property_count_u32() returns 0, which passes the negative error
> > check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
> > zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
> > when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
> > unsigned comparisons when counting TM channels.
> > 
> > Return -ENOENT when device_property_count_u32() reports zero elements.
> >   
> 
> Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Applied 1 and 2 to the togreg branch of iio.git given we are late in the cycle.
That should mean these go upstream in the coming merge window.

> 
> > Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> > Closes: https://sashiko.dev/#/bug/linux-d8ad5868-82f5-4c97-bc67-84ceebb10a1a
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> > 
> >    
> 

