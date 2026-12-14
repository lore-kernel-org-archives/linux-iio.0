Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248402;
	b=ORVAo3/NUVKvTeCdbFsrlDsoVIKtvywVFn1bwF1z3beR0h712zb3VxkpJAI2fgOgeaSy
	 Er1kepwZh/DFuZRtkUOoLdAlEnfMvqaNLJDmslPzJ0nMH7muaPmhSdpHQ6u8dLZ3vjp8H
	 97jcaMQLLvc7BCIN836Jjv4tRgHwLEg2DA6IkCA8vr5f5OEU2K70TqFQmGCXWArDBkr6X
	 Iwoq2/tqlsmPJ+h24ckXxk5UiB6hdIuroh1cPBn2973H9Ux1CmTiRKoYanYbqVbOvHChC
	 yk9u29HJx44FVmLoS5Fsvo4FDJ2wPmg3IGNxNYYHqY50pnzt4NK9G2Nj1IQ2s92W8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AnlGF1j3X2mWWlAWEotYAhQbAaElZy3W+rTQyVDU7J4=;
	b=Fx7eol9KuiVxPyYhotEAevTY5D/AAHJJhDWwBt+TZ2t3QI4ilD7rdoo5rtxKaP7FfhPS
	 04+DkJmg2doauThkbUm58GniB3kPgEDnx9nxeU0zMi/k7/Bv9fSG+nMxY1lPxLbvNsLH1
	 qIe7DiXC93P/qVDHgKAShZCOI5onzEr03AR/hlWBqwJYXOvimvWM99AboG6UY9LVTVSB4
	 tkqlG4Ap6ILmgrrRskyPpqdUo68opSWZROXAdy5lDoF2GI73I+u8vTJ2PdIR8IDx5DX0d
	 Nyw/3xQ2DLuSvU2IA32s2K7ieh5++isXKQY75LHKQgbsDCy7J92X2tdFEGqjh4jafqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZB2TN4w6;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A0C606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZB2TN4w6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797248402; x=1828784402;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wy5V7nQE58nQFQIOAx22pEfIonU5icyMcBWQqoFcpTw=;
  b=ZB2TN4w67ul6kXE3WD/gUJJoTGZbHcruhfNEB8Qa392JmvujG3ujSvIo
   18nIccmGEasslBpkx/1Evaq0TZv9Wi454qtZjDN0/YXQnAp9PPHYTJYSm
   q4Z5tCnL0DpP9oQG/AX8zIRwmAvxswcYgZed54B8tE08nML5PU9vSt8sX
   a+N3DrhyxLPAU6JwHFlCSCNlch1x1nTLQtOr8os7zt1GqoWw1VXtpRZVf
   t/ZA37NWH69sr2UkpVaivmyEBJ4mFl2rRb5VVHq/RQd5Av8XLgT9vQQBa
   wEMJUbQTdD73yXJLYXkrR/8GqkV/FfeejmTIYVm8M1o8Vv3j/umIOASiV
   Q==;
X-CSE-ConnectionGUID: aZ5FWRDfQviBoIJsN6Ylzg==
X-CSE-MsgGUID: t/Qz2G5HT8mdGrgoZhyJnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="578803"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="578803"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:40:01 -0800
X-CSE-ConnectionGUID: rLpyArJhTLKaB9UBt4TMPQ==
X-CSE-MsgGUID: 94eszxGyTtOoP8If8Tcyig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8123579"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:39:58 -0800
Date: Mon, 14 Dec 2026 13:39:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: maoyixie.tju@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Denis Rastyogin <gerben@altlinux.org>,
	Nishant Malpani <nish.malpani25@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Crt Mori <cmo@melexis.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Jagath Jog J <jagathjog1996@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH 2/8] iio: temperature: mlx90614: fix the IIR code written
 on the MLX90615
Message-ID: <ax_Vi26L3Pfklpyb@ashevche-desk.local>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
 <20261214-iio-register-value-checks-v1-2-2b1df35ea10b@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-iio-register-value-checks-v1-2-2b1df35ea10b@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 02:44:02PM +0800, Maoyi Xie via B4 Relay wrote:
> 
> On the MLX90615, iir_values[0] holds the rate of IIR code 1, since code
> 0 is forbidden. mlx90614_read_raw() reads code c from iir_values[c - 1].
> mlx90614_iir_search() starts its search at index 1 and writes the index
> itself as the code.
> 
> Writing 0.5 Hz stores code 1, which is 5 Hz. Writing 5 Hz fails with
> -EINVAL, although read_avail lists it. Writing 0 matches the unused
> last element and stores code 7.
> 
> Compare the value with iir_values[i - iir_valid_offset], as the read
> path does. A write of 0 then fails with -EINVAL, as on the MLX90614.
> The MLX90614 has an offset of 0 and does not change.

Have you browsed linux-iio@ mailing list archive for any preliminary work
(for all of your patches in the series)? Because this rings a bell that
the case was already discussed in the past, but I have a weak memory of
it, so please double check.

-- 
With Best Regards,
Andy Shevchenko


