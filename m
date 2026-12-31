Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700177;
	b=pjFmzoIQy+lepktoDF1tj/P0o35JUBjxQb7bWzngRCUVTUkdrhZZCBbXTku2HI1wDreP
	 QQZFbMscsDeVKn57irupLIXi2akmCL5d/p0zb9xyS4N9uPbrnWAJ9STFfm6/GhVTlYUA/
	 wD7rfr3f8vUWdE6eItGFav5kTH1KtxhClP3rEnk3kUpRU+kCiLJ5XC6rgoAAxVQ+YCHjQ
	 qsvDR0FtyuHuPV4DLUbhpVcSnzPu7miszxHI0TrRwVPCpk/xGLkF7ZggdAZbDGxxt7v9n
	 tfJXvl4w31Hvn6HQa8AuHxRDjMhPdgGsVboj/n0+qrNhaXYc0SFj8Uzbz3NPOe7McwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700177;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=s/ee8lKfGelVMOFi7JjoXvDf64mdjvTMoZF9gW6ihx4=;
	b=qfQE9EnuJC04zUKNrDFEMmyIZprgRC07XJcMinCkt4JVVr45SxxyTstyZDwL36452jSr
	 O+LebsQtQt2b/Cwo7WUkQk5jKGAsyggbqhKN0lJ2MV2/Fe2SXIEZM5QXlPU0eTVVatlQ8
	 ZY1tgAZlbP6K3CQ8JVwocd6oyvoWos1PoCwl8N+LbDk6+s9sYXeXMvx7Qe01lDIzRwtyd
	 zH54C6cGKuBMxWSJJDnQ8nBJtfLRy7Sh9FMGcvOV9Ok4KXIPD8CA/+R7y6bdKvGStGjsy
	 6L3w79GR0vg8HJTASDpNaJGgg5XOZ3LxwvTMSXmb5noB6T1dEU4Lp2qrhuN7HF0TRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PPHarXAB;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8600606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 06:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8600606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PPHarXAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798700167; bh=s/ee8lKfGelVMOFi7JjoXvDf64mdjvTMoZF9gW6ihx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PPHarXABvEd5gR8vYI5tJ3o+YgQvwS7oHQrmBmPPYwQvLyMTG31vI6eEBsGwi5IE/
	 /qjvoz72QIIMaPId+xOwDvOrYKQGPHfmao+G3+EyqcLNFXw4gihQGaWE2PbqVja4V/
	 Ny7jqb4s8RiRiKHnE44elaoAWOOqpsJ9gp+BkdpM=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id E051B45B; Thu, 31 Dec 2026 14:56:05 +0800
X-QQ-mid: xmsmtpt1798700165tyzzhewzi
Message-ID: <tencent_AB8126A992920EDC54C946AA7BCB2A57CE06@qq.com>
X-QQ-XMAILINFO: MoDgCP4/4Q6U58vlmFoaTUE8uwGI9Yve9EqO13aLlQ2i7PX2T0I8Hny3SRdG5j
	 nZQKiu662lt79YoXHEyY1XZWsl6d/vmU+82G8jcZiHXYh2x7sce9iHYjjxtSkF8hTK1lXLC02FY+
	 mmHjM9OjrpnC1ijBgnmMqgvrTOY3k4Syh8SwWlZQPyhTIjeLJwC/HUr1na0mVk+emO+chnNr73Wf
	 jzo2N5bTTvLNbsP5WtAfFIVA0GhOUVw4n1qQPPoP8uL/PEYEH2UO7BAsjTqA+2S7zGv4xYLQdf91
	 SI9Qb4k9w9gZJmQC2ThLKHnMMknNo0u59b1Ek7tXOIXf+k36ejLy1NO3IA722ei7sCKvVCO02BMH
	 VhaNvfB453NP7yErOSak0naWOcIfiqOQN4gyAjE++PHYfMgx8Zwvs14+FU32GqTId+umQR1xgrXW
	 6KkMBytx5UCzT/F24naxZ5pZagY29SBwLOUn8wINMW9zWHaWBUAZv687XVlL/3z1ZS0GUTJ0Zb2q
	 Uu0rrqvNR8V2hNx5RivKjaNCOod6WJ7QqJ4Sny2rE1U2x5BLHHy379y/1Kx4xTxbQ/2IM2hHd54K
	 za8gTqdRea4ly3rqv5hZQMnIwsSVTka+DbziOyNhq3wNy+VuVOdPpZhuoPJnJHqdQ1bpPtvvZMsp
	 9NfG1XJu7PtbNvaOMY/fLBTthzj0cxf1F9+vghkfwaoU4Q18GlJ2Vaiu2HAJ9AhbgW+Ze9roFWb6
	 fLfOoUOrCCNTzXB0ozQdEpsSDBMywvbK6u5MHb10T76jKK2kwpfpap7y8ieO8nE/ExV0BJWSytla
	 a9SjtbOBNtv3QFOsONtrW1adaKhQH49KuuvhmDc9feRtUlYimKmWwCeXDavHVK+KDupoLieBVJAG
	 ltCU63kHja/5Spkj5JbzLTC/wBsI27ibGANrYn4n+TrkJhjwxC9NbdbCSYiZxuSd9zpMhV9Gh+hl
	 AU1wpqimSAc3UHpWDPNOq7vv7ReGtQ+Ej8Z/a3a1y+rbJb6rp8rWURCpomSzwjFPYqUtXvjL0kI6
	 pytkDMEDeYxblQBfEfNHvCJuiOdvCl4zZi36zHrx3p/zTaKPvfLZPDhRB1caJ6BDy0iPeKqYDoYb
	 u0L+eDXOrdKi+4Nc4yJAuuUWG0reSZqKgbQuHn
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Congqiang Gao <2653430692@qq.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: chemical: sgp40: fix whitespace issues
Date: Thu, 31 Dec 2026 14:56:06 +0800
X-OQ-MSGID: <179870016675.10588.8349358386196503883@qq.com>
In-Reply-To: <67b9827a-64c0-4b71-a439-4f147e91daeb@kernel.org>
References: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
 <azPABT4oBpiZrRh3@ashevche-desk.local>
 <67b9827a-64c0-4b71-a439-4f147e91daeb@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 30, 2026 at 12:47:11PM +0100, Joshua Crofts wrote:
> On 29-Dec-26 15:13, Andy Shevchenko wrote:
> > I have a mixing feeling about this. The code can be improved in other aspects,
> > such as use of BIT() instead of plain (1 << ...) cases. So, gradually it may be
> > moved towards better indentation while doing real improvements.
>
> I'd be a bit weary of using BIT() here, as these are calculations, not masks.
>
> Sashiko also points out that this causes type promotion as BIT() expands to unsigned
> long, promoting and messing up signed types.

Agreed, thanks for pointing this out. These values are arithmetic
scale factors, not bit masks, and BIT() expands to unsigned long, which
changes the type promotion rules in this fixed-point code. I've dropped
the BIT() conversion patch and sent v3 with only the whitespace
cleanups.

