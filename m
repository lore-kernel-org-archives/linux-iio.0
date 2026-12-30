Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618397;
	b=wnq0vTFdu0/F9csAvuuHH6TbdMWZaNRxY7Zi52ZqXjJoZti3cJUks7wypORnWPCEJ5W1
	 vmFw3Z5pE1MUHIMGQv2FMTGnXG0Bkdlnx9pB0cnSCJLIt74iHL5Ecz9JjmA+lA+RNQ1I7
	 6SmTPV/zyv3Mcs0X2OTmqKYWvCfQlLL5c7O5nzy8732JBGOX62oqYwLOQv79TDLrYDboe
	 IBzc1xSJTzMG7fvOo7GcSjTbnsatJm2U0HTV3rlJOIeQcqTDUYLG41sshUilLcheS+Vxc
	 HHsrCVZ/l1WeOJuxYEm2dWWF7fD1zUpEFsrAaleCotsNCmmCZ1E6bnZ6q2mkIFBLFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618397;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yOYZlVJr210Us2cMGkfcDLj5TXWpVZxNOEvlTbVlykQ=;
	b=qKuyNjrd4AlR2oUEWNeTIHpYdTv01WMJZ9ZQolTGIrZclMRr/AmTlwFCIKqVJHrcLlkt
	 C/lowjDMDH0dh07Z6t3MyChljanXhWFbMkZlmHcNGpqqrFRUOZMJT2G3SpbQ9S+AsZFdv
	 UlNIOWx4QgZ5qBOd07R+UNW+sob83HhMqGzCHkocF3zTF6obcU6oEtPhDVqjWtVKKkzeU
	 L63/nnBp3G48FFyQ5J9lK8f35QAa3TD4wDnMfZB2NZAbiD4IHSNaSdVLcsdw0HM3vcWxt
	 WiVT4LmcyLV/ePoF6llivimYWstw5cNtwtDKkPZAwCR0KubqK1MFM61F7qYUFNfb8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8fGaxP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD174606A31F;
	Wed, 30 Dec 2026 08:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8fGaxP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66F9D1F000DA;
	Wed, 30 Dec 2026 08:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618397;
	bh=yOYZlVJr210Us2cMGkfcDLj5TXWpVZxNOEvlTbVlykQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y8fGaxP2XSMjxqqnXGgs/TCnV1J35LGrcDEjBkjZthe4GaD6DTvxTEEndmugJmlR0
	 yyVcbNlDLFfEy4d8Sf8pfyogbNR08Ey1Wm7+7FEZ+tam7cfIrUT3XT7zuieytLGU14
	 z9UXyX+qmc+Sg4eWGTE1qD3RVhqQ4jXDhINuJO7oYZlTrm8NEgCTy04PEXGQ5DvKKj
	 EkejaQCThKKAOhAMf3PjDVgJXO1kAS2Q7fcVT2oS3EHFovdsZTizpvIO5D+CVh8j8+
	 FIqWI9je4LDsZmNls/e6QATt7zU2XNg/nXI/hkKu0WlZAdAMLWwH4DT7ArbPgpUm42
	 u38e2a1b70l0g==
Message-ID: <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
Date: Wed, 30 Dec 2026 09:13:18 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs
 removal
To: Yuansheng Yang <0xbeac@gmail.com>, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261230062749.1388607-1-0xbeac@gmail.com>
 <20261230062749.1388607-3-0xbeac@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230062749.1388607-3-0xbeac@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 7:27, Yuansheng Yang wrote:
>  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
>  {
> -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> +	struct iio_loop_info *loop_trig;
> +	struct task_struct *task;
> +
> +	guard(mutex)(&iio_loop_lock);
>  
> +	loop_trig = iio_trigger_get_drvdata(trig);
>  	if (state) {
> -		loop_trig->task = kthread_run(iio_loop_thread,
> -					      trig, trig->name);
> -		if (IS_ERR(loop_trig->task)) {
> +		if (!loop_trig)
> +			return -ENODEV;

-ENODATA is better.

-- 
Kind regards,
Joshua Crofts

