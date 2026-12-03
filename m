Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317389;
	b=OyiUA4SfLbF19cKROTXAG2VNxcgxUzbODqSnvf8f26RCfi1x9tfePkkuuqu4MPo1WA1L
	 8vyxUxaeJa1kxul/rVJ9JHxnJ733Za29ogXWv5UB6pG136xf9xO3S7kAeUibfRu//AU1U
	 70ECb86Myy3wft+ZdeHg1VSeQlLgp3t9xa39m1HPYuzhe0PJtWgYxIV4mF1K5aNxgbwhJ
	 rYP10bNCfQxzjpDjDFP6QsPLKcRE9zVZWpsATAoyGNiZ3BX/ZK7ltnN9KfjXmkzIC3EwO
	 z44ZjkD2R9s6jQasBMVCfBucD2R+VxKzlId8e6c0ptjO4dhtUUT0csTa/Y2QUrh6fug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=J++C2tq06KRC9PkZ6cKNnEKejrS+QnPeyDR2noyxiGk=;
	b=a21N+93Oe7Pi2fbkOHRogpYOjcIMYfzQKafhln5WpjGbLZeLlqyI35MmXt1KNhLIoPR9
	 MbAFh1ZYDQK0kU1/oF5UZCV5OQjb/zl3Co490yvNr+x0cBxK0A0rkiCmNDf5toe5q491t
	 vV3tLJcNE0yWJQCm82ZrR9lBXWdRSpNAV6aCENAD2fakLEY8d4371rVnR9JJfdmeYSNd6
	 Pd2kqiu+Uh0Mux3HW/oZMOnmfs76x28RUwYC8H6v6GxzwZ7Iz6YRYMpzfRTu94QT3krZf
	 2Vl0GMf/DkUNpKZXnClpBDb/sx4QA3PmPcPKuGUFR5R7+E1LT3pHvxBmze24hmwTvPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YvkPvHFF;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5056606A32C;
	Thu,  3 Dec 2026 17:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5056606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YvkPvHFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317389; x=1827853389;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=J++C2tq06KRC9PkZ6cKNnEKejrS+QnPeyDR2noyxiGk=;
  b=YvkPvHFFJia8l+lFcp2azM7DoDsbGU6W7aHJXCjHFrN8UWkNrDZQMo14
   sqxnSPEZ1CaEo8urLKKZI4uvtTRgknDqwNikmUzpRaOOvgsoyDRQIeZTG
   sB5I2YM8tg2E5RpVX7+WcGMDMHLGUniTrWHGS9pF2t9DHlxDum7vjWLl7
   UeUwOfXg7qNh4yZBh/Ww8AtS3QPkuRQy2zUxE4obCMZo3wGztcXsEQVVk
   2nVk3edyiJdY3h70sZgn1HbqeeJpVaCCnLbWkeFDCVU1CRxjGXj/aprdC
   N1cPnNF2G2nLFEoEHH+kqXsKlcVuBMIGodaPuQytgQX89Pat4DGPf0N2p
   g==;
X-CSE-ConnectionGUID: TnrCj+rBSVCK/6J5vBTdDA==
X-CSE-MsgGUID: f8yLAo3dTXCIdX0Y1ZYl0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5166643"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5166643"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:03:04 -0800
X-CSE-ConnectionGUID: el7WzrcORQaGfrgOa+oxzg==
X-CSE-MsgGUID: SR5KeNaoQ/q3NeCn7G2nHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13931182"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:03:01 -0800
Date: Thu, 3 Dec 2026 19:02:58 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 08/11] iio: adc: ad7793: move platform data
 definitions into the driver
Message-ID: <axGgwof4fQ7XWx4x@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-8-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-8-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:40PM +0000, Nuno Sá wrote:
> There are no in-tree users of struct ad7793_platform_data and the
> driver is about to get its configuration from firmware properties.
> Move the enums and the structure from the platform data header into
> the driver, where they are still useful to describe the configuration,
> and drop the header.
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


