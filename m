Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636947;
	b=5K+PWN/IUFXKxqAw9h6BhpDZP+1Tfi6SYKavSk4ZPwp51IORZNskTaRKaPDKsmjmUC6p
	 clpNtaRbovkj+/GDBjvlVEacJi410BzmuFbrujAmvbAngEiQKT8yW5/MD0xMjsWopxAEb
	 22fNZAn4IAbS8sRXdsxliitaQVC1sq0XaJ5tm3oaosv6TRVXdTPeO6VBlKm0yUq85tYCI
	 ffM5wmeLMcYZ4tyE8ieISJuaO979OeXeu4qLpnnYh1jFCw4WvOXgzsAxR8sO/HoiRLL6l
	 vZqsLldi5CYBl66i7cKuFMntJ9iQ9Yr4PBRwbOJ3ak0Fh1Vge5BzpvgFj04e3FNlpQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=GOE/pBe9YFAFZJHSN78vSiVP0gaQYt4yZ65xSYFx40o=;
	b=SIDtytx6ZjK1zkjdQRcKuXL8VqIfowS/oBhHsOhFsO+WJdUyIu1hUL+ivz1qBgkqDXyW
	 DP+a9Q7N6LRtBo5UJgKWLI2utwj6+k9dNxnqi/A6XjiwTUX36HEDZYkqYMsj0nmqbb+qX
	 +MGqNlbPnlsd3X9R8Cocc7bSqpwjv8bQJjRwBGIFosyp6JE9j28UKE/wT6KahlAPFYL/5
	 4TxAvUhzfFZdwNW4zegPFkcSjvSXUIxmEN7sc2uN9IYaVV7ezBvqemp0QZAIIAIIaqLrV
	 hVm1EdCaXNS2LGudGXx9HlmsdaYf91irdJA3su6MttEyXuBkEBzk0Spg9v0zc5SchzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLZ2IkDl;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74579606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74579606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLZ2IkDl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636947; x=1829172947;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=GOE/pBe9YFAFZJHSN78vSiVP0gaQYt4yZ65xSYFx40o=;
  b=mLZ2IkDliGoVp4wqaFbuLzEUZKvfQ7dWi7DyitjwdT9kEdYYt5Wo48pH
   1SU7kQz2XjtjGduEO6GLXch+Lgax+R6FhESO610jS17SA7kPx66jaWRv7
   cVCVDjjTkWY/tJch3sy4hhqCMTgkBWSTUJM4zELDhZvkfsrPK8kWc0P+B
   Zl7DeUXvj/EhTEvQd6vtWfssYzdlQsgnIk3P5+Z6aAplYmTmH5BvY1slb
   cmDh6b6tEMPQ5G2BMatJ5v3qg+hQOWgHhlBngJuMtLjJcJYQqVD0D7bY3
   Q8oeNp7/z2FTMYC93Yp6Ny5J0qg0Wru2Hoxh97qWBqmE4fZydpTKW3sGo
   Q==;
X-CSE-ConnectionGUID: kgeXWMAQSnutugpyW8vv1w==
X-CSE-MsgGUID: czQuQVWWQC+XfT4aSwqr+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6824572"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6824572"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:35:47 -0800
X-CSE-ConnectionGUID: xXoZPo2DQXqw/pMAN/pXYw==
X-CSE-MsgGUID: w0J0svjSQL2B5JI01XrEsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19785853"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:35:45 -0800
Date: Sat, 19 Dec 2026 01:35:42 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	Siratul Islam <siratul.islam@linux.dev>
Subject: Re: [PATCH v4 1/6] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
Message-ID: <ayXDTsAZEwXW7meo@ashevche-desk.local>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
 <20261218-b4-max5481-cleanups-v4-1-ec082fa009c0@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-b4-max5481-cleanups-v4-1-ec082fa009c0@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 08:57:51AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Serialize SPI frame updates in max5481_write_cmd() with a mutex so
> concurrent sysfs writes do not corrupt the shared DMA buffer.

...

>  struct max5481_data {
>  	struct spi_device *spi;
> +    /* Protects SPI transfer buffer msg */
> +	struct mutex lock;

Your change is mangled.

>  	const struct max5481_cfg *cfg;
>  	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
>  };

...

>  static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
>  {
>  	struct spi_device *spi = data->spi;
> +	guard(mutex)(&data->lock);

Add blank line before guard()() as well, it's not a definition, it's an
"operator".

>  	data->msg[0] = cmd;

-- 
With Best Regards,
Andy Shevchenko


