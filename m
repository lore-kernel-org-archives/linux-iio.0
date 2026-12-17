Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507432;
	b=rVQC+xMC/8YbngAdzlZVazkDi6mzLtIKR/nm6qMMA4mYlNgEob20hCJ8VUY8ibw5QoG3
	 hSuVhJqTaxXbbWZZIwAG/nN6tjB1NZSOtV6syHKjaJPxvan+EXAoZdXuDThhIKR5MTGeW
	 qH3lCR3jVKa1ZDeUlnJnOp9HyDYB2krzG8kC2IPfBP04mqxFH0QL7aZ2PdOw0y86axsDL
	 FxEe2bow6XicrljAVqcK9GXnuOkV+kcBotQDLvyl3TIsW7utVb0BtA9yZOu/P8zcqLLO6
	 rxXbQDAM777hkN45hR9ffa3t+BL8tWad+R6wfq+RUbA0FqcQ/irJkhjYjt4S7b7LoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507432;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zl+XVlgj08732KqWbSKA6vU2gh9GdasNSvOpR/LZ56Q=;
	b=CkcqwATIYOz7Tm2l/kDftHWJe+MVHE042olOXqbNtARVQ6yXR22c3O2XmU1V9kH1STxP
	 64gajeSdfKvbhUUcgB4B7GS6+AH9L8oj5IXc654h1kklE3JIR6x/GvCjK1CZOfqdskSkW
	 f92ES3cBWE/kWUEHgzw+GBpDsodKPRaLbleFS06b9HXpJ0LUyea4wc/Cuvh8DYk5oLAKW
	 9tRy+d6FRv6j7k/W+oKaC9EvWxSKMLb3Kr/+NJOasJOSDrpbIPMMag+SVsBjBwHOmEOLA
	 1UyhSeB/NRCxyOG3KWjlCRfVzrY7LjY8hJh30ZtnPw5QvAZBcdvY/WxIazSBmUCKkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JefvKU8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B37606A31D;
	Thu, 17 Dec 2026 11:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JefvKU8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BE41F00936;
	Thu, 17 Dec 2026 11:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507431;
	bh=zl+XVlgj08732KqWbSKA6vU2gh9GdasNSvOpR/LZ56Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JefvKU8wh2wxKJ64d2kIEwBloIBxn84xsyO5F1shKzXRCuh1KFGSvu1Kn5LHOHHhE
	 BaTLwLtail4TTRyIRlca8vwKHYK1f23KT6YBXPPj4U8iol5cZg9jeYGpTCGqE3Ybgo
	 0t9gI91iSOZq7yO4pz2aBpvGd64OdHRoihqEu5qBjQN8SnmFoo5AVgLKGFKAkljw0N
	 zvHwdyTjCFTVM80wYhmQBguE9YlkZFogdQr35b+801oNbES5YXs4wXQOrD0+Wd0+n+
	 zbqwXJGR99p/rktUzR8xvkDxaNTBVNGLGCRQ6UqHAQ1iXeP5W1jwzGsFNQGWUZtAvE
	 vW2uFcpTwyjyA==
Message-ID: <b480c687-6ee4-42f9-91cb-56d13c195892@kernel.org>
Date: Thu, 17 Dec 2026 12:37:07 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: chemical: ccs811: Restrict data-ready trigger to own
 device
To: Nikhil Gautam <nikhilgtr@gmail.com>, linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, jic23@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, andy@kernel.org, andriy.shevchenko@intel.com
References: <20261214114829.20358-1-nikhilgtr@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261214114829.20358-1-nikhilgtr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14-Dec-26 12:48, Nikhil Gautam wrote:
> The CCS811 data-ready trigger is driven by the sensor's nINT line, and
> its set_trigger_state() callback reprograms the MEAS_MODE register of
> the sensor. Nothing prevents another IIO device from attaching to this
> trigger, in which case set_trigger_state() is called without the
> CCS811 device being in buffered mode, so the MEAS_MODE read-modify-write
> is not serialised against direct mode accesses of the CCS811 itself.
> 
> The data-ready interrupt is also only useful to the CCS811, as nINT is
> only released when ALG_RESULT_DATA is read, which is done by the CCS811
> trigger handler.
> 
> Set .validate_device to iio_trigger_validate_own_device so that only the
> CCS811 IIO device can use its data-ready trigger.
> 
> Fixes: f1f065d7ac30 ("iio: chemical: ccs811: Add support for data ready trigger")
> Signed-off-by: Nikhil Gautam <nikhilgtr@gmail.com>
> ---

LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

