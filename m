Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437077;
	b=4Txz0S+NlKaM3XwIX0T9tYDPo8JmODDi4/KyBoawPQ3l/6iX1UvzjeKZvczGMfbpGKil
	 EIDWKeEJ1lrhwJelbAOr6Ki3INalgYjFlz1u+eQr4zcF+1wmzKYwLGKlCKMgF/1o1wFVD
	 encyVBo6a32Ikno+TxPMY7BuAvuWGhLm29l0C528NWHP5Mn75cBWyN4wphS//UfNT0DKO
	 gxIskP29lUVDciYFzRLLmfI5ge/9srNPD5in3C0rH792qmQPIS9LVUL5BVNz9/b7p+fZH
	 f8IK4sPKXdTv2dyKImHyMjIps3PrXpeKc7HIMHRIK9L6UBUW80tk7OPVVxZFEnk1L2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=bOLFuRVylO0vLT6c1pPB0sR7pV5oAjgKgNU9ho2ZpcI=;
	b=e4o//5RRhl47LqAvL1APWSoRqiS9Wk8TX2rngSuOYsduHUEC2uFp3+MrX40yyed9wEjV
	 VpjTpMTAlU8LEgQfOTRmU0dDFfLndI4MiIGPaJ5fWeUPHRLJGJO40QClYJPciohAKcM2T
	 DYRPsMvy8TACEmbGJN683zBnkrLiS8BrKsaQ8IRdxP5CLQD/7yL3aSNLUmGO3xCauTVJ4
	 ChSqCt9PWrsqZNyi0TuXvYC6DxlkaAP9uemuy5elHYkx5sUlnzmx69rCIX0HXyQolI5He
	 4TT21juAXj+46+9rpGmlYNXKsc+IxOwY6BARn3SwnmVQeLTUgqIA/Mpnzz+bdsW0lIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TAmvKqP+;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B058E606A31D;
	Wed, 16 Dec 2026 16:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B058E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TAmvKqP+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437076; x=1828973076;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=bOLFuRVylO0vLT6c1pPB0sR7pV5oAjgKgNU9ho2ZpcI=;
  b=TAmvKqP+TZIUUiyRoJGkkmd8Bu36666DUcluyyRptC83v8l6o2mzdC3Q
   +qVQ6FhHOieMG97gYQs37T/eh4VTvfqWS/9FDWXpLPD1T9GOLA9PqzNdJ
   LYA9VuN5p36Ew9QsR8MMk8XA1mnfL79A9JNqr70POABjAhZwLy5QjzQ7v
   JGlE1JSH1m7NRk4kfgWqe+JfJaEVVfIFWeHKA7yU4Emn6yGbHDBYRIh2j
   J5ZJlpxCGrm5kzLbI+/yBT4/bKQGyqhJIwsFcP7eat1qDYinMGano8yx7
   UFiYB29JDKHjWMKtiJ+t/40h56ZojAOKlqHlsSF7prJJXwb2+JUqLLdSa
   w==;
X-CSE-ConnectionGUID: bFg4eZchSA+lWD1snsXRKA==
X-CSE-MsgGUID: Q8B+xIQHSHqqRgL1hZqhtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6425628"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6425628"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:04:21 -0800
X-CSE-ConnectionGUID: 6F2/METDQ+aRi2aN5vy+rQ==
X-CSE-MsgGUID: HnoKP+ohQZOtP7MVODcqHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19108929"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:04:18 -0800
Date: Wed, 16 Dec 2026 18:04:16 +0200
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
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Message-ID: <ayK2gIU8pJSxfbNs@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <ayKCc4tuDE_2JWjg@ashevche-desk.local>
 <ayKDEUYenMyJFyMD@ashevche-desk.local>
 <20261216131321.131d79df4b82c9b4@analog.com>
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
In-Reply-To: <20261216131321.131d79df4b82c9b4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 01:13:21PM +0000, Nuno Sá wrote:
> On Wed, 16 Dec 2026 14:24:49 +0200, Andy Shevchenko wrote:
> > On Wed, Dec 16, 2026 at 02:22:17PM +0200, Andy Shevchenko wrote:
> > > On Wed, Dec 16, 2026 at 12:01:43PM +0000, Nuno Sá wrote:
> > > > The ad7793 driver can still only be configured through platform data,
> > > > which nothing in tree provides anymore, and it refuses to probe without
> > > > it. That leaves the driver unusable on any modern system. This series
> > > > drops the platform data and adds a binding and firmware properties
> > > > instead.
> > > > 
> > > > The ad7266, ad7887 and ad7791 patches from previous revisions were
> > > > already applied, so only the ad7793 ones are left.
> > > > 
> > > > I want to keep the changes to a minimum and not end up with a big
> > > > refactor.
> > > > 
> > > > This series was also prepared with the help of AI tools.
> > > 
> > > Wait a bit, really. This series has same issues in the first patch I just
> > > pointed in the previous round a twenty minutes or so ago.
> >
> > Ah, it's even worse, it looks like a dup of
> > https://lore.kernel.org/linux-iio/20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com/
> > But there is no nothing to explain why it was sent!
> 
> I replied on the cover of the other one to disregard it. Connection lost
> and did not send all the patches.

Oh, I see, bad timing for replies.
Nevertheless, my comment and tag still stay.

-- 
With Best Regards,
Andy Shevchenko


