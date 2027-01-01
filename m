Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831453;
	b=TNHhQpD7R5iwytYw5QJNhavbWOQNeLw5Gy//8W7swgfkkwG282Y5gRmc05SZEEI8Fpje
	 VJPLHOWsvLuURtK/Pm3e8fR8Pozbln/af75UcDuMrNqTt9718fJhAUkfSJcWHz9WxqRk/
	 ofApFNpoGc7ZYavcqLr4Yo7zOaSpF656IGPqoEvUt6ONqFAgmjh+aJOIEFWJ19Ma/HviB
	 1HAGOortWzvsWsNQlb2vnVFtY88cktE3RhLbWct18GkvYlAkHB83CT2RxK3n8macjBuKy
	 PEM7pDAPWLcOQ/VIJGTvTeb3oNf8D4acbfhAtW0XYG/hX0RRWT5U9MHOMd0bpnFio5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831453;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=NNVooDsvkSc1VAUjyQOOQ9OHuPt5cWNNKviCf6w6GxI=;
	b=DwH9GYvcmwwrLXbIAPQlngcjO8oi2NKFVjyijFr3LG9HchUuwysCJ0bcJA4XBQgZZCgS
	 hjiHz8RMsDzcuLisIureYc53sCEcpA4yGK/bnJP5m+6euAp7waG96ODOyolQv0GfJ6m8m
	 l5m5nbSwXde4AKN3aoKrbMtMrTR4IPqFyUIBiodQ35BI1mHdjIIUDtDecgk+KGx0Lpt1r
	 OhtuzYT9jdpNvnnwp5VTgXR2jczTvrJCKLs5KDs4wPkfu8vHoctRobc3UUFsk3djLyiXg
	 xOt8YyvB9/o1cDD95RSIpyrOkwQefUD5fDjnkMoC571EIv5B2fvzrKS3bliLl4zJwTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=i5fVhXU2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44CB606A683;
	Fri,  1 Jan 2027 19:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=i5fVhXU2
ARC-Seal: i=1; a=rsa-sha256; t=1798831435; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=A1n3MYTGvyWh946SOGov54sadMzGBS+q4a2X1vdCgxBfzi+kWSvjwWwmVijrpjqC6/p9MfbnH0b4cfn+VUb+06+MO5e4AL0pRVOhhw/RSLRrk8rVQ1acBdsIbWsfykLFOMitQZnRP0UbOB1dRIQ+HtfMscX4HvBGqOOC4dm2YbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798831435; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=NNVooDsvkSc1VAUjyQOOQ9OHuPt5cWNNKviCf6w6GxI=; 
	b=f45iIQpkcxB6r7tiUCt7y6TIf/wOBYS6efBAMA99Jn3Z51+fOEq+Kq7IuDzQKZ/qVQWjOZFR2dltSzb5Ce55Bs2vwzXjsjQtb7CI7JbavTdRlCHdRxiROuZQVuWdYyDMxLwzscE1vmmz++YDbO/+AJKTSRCQoM+eD7EAEYrQ4Mo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=i5fVhXU2ZmiG2TWBCaZfGWnfoC5FoWnMvx4FPGdqi+0leFTrCmjSWx/JTVlorDEpvvXLqOWknNAokY12fpkBxgFsvCprZN2pvd4wiWSbJNPHBR3wk9j55DdZpjhquFdVoF+1TTE5LhSvheO/ZmYiMkESOeajcKv99R8d84YVaPs=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=NNVooDsvkSc1VAUjyQOOQ9OHuPt5cWNNKviCf6w6GxI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798831433578567.4992490405186;
	Fri, 1 Jan 2027 20:23:53 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: jic23@kernel.org,
	crofts@kernel.org
Cc: ariana.lazar@microchip.com,
	vidhu.linux@gmail.com,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: dac: mcp47feb02: fix powerdown state read back at probe
Date: Fri,  1 Jan 2027 19:23:52 +0000
Message-ID: <20270101192352.315436-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231174816.2effb2f0@jic23-hlaptop>
References: <20261231174816.2effb2f0@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Thanks Jonathan, and thanks Joshua for the review.

Luciano
