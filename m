Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736360;
	b=Qe5lgw8Z745lFjlanp/qgSagw9iJta/E24VGRRn+BSaICzHj2dsqy0iVCItukoTh9X4l
	 yj0smDfDyz4Rd//MvpKK1dBkgs+h6ae2C74F/pgq7Hx35GHIxbcBIICtyu+KhbecKO1A8
	 Pz04MpdRrM5/5GjwWPLdHZv/AVbbs9ElUVaWEC6W8nVFeKRWd5oRCkFuha/fjPOZEVMkc
	 Q0QYgfj5j0IIq7iqvU3BQYUD8IBOZ1/yD80BILkRM1KSowBnCwUIMTcWK5ryXOD/ST0EE
	 uLGMMlBubAowFnGqbTRs+vvVfUps7huofjZsyrxD3DzQk/m6eRn0lgTZ2H1axcJiFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736360;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To;
	bh=G59tJhXz+GJfUWD92WxRZPGbrEVnLigrPPkJ3g2zhPo=;
	b=zN1p+kpEZJpDAlYWf0ZnLC6MmDqT1Tei5RGEMz0uUst2isGIqHg7k02yT/64PmSqv1vz
	 Vk9pmiInXYRR8KoXkhGr0ahIFB1l2M5torOr6eqiGzn/nQ4GrQ8cA15CBIBebzCXlrsbt
	 AYUURfONrFI5ILlavPGXvgUoMBbnaCvkizSkop3P2r/Hax+JnnO25re1DEfXx5dasPQrM
	 tNvyN6Fpw7Cda8efwmxoNvfTlu3Tor0T6+7F1xf6GqqWQaoF91MOh5e7uPUSA6uhhPgUK
	 IEhtNGcaN9OxItowQX1y/XEjryhba4nTUxE5a96WxbP9F+AzFH7KGfRpT+aPMj6uDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=JVznCkxr;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=CqfZhPnk;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3E5606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 13:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=JVznCkxr;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=CqfZhPnk
DKIM-Signature: a=rsa-sha256; b=JVznCkxrmygY2bI+H16WtCsGHbAdOCdGXMx8rQW9/sBSqKLPnpCVoVpb9FPhCngWm9u81/WdxPu5Hx3h5YV5lJhnMgsRHJE0SAB2NZZ8tNShD76/v2D5QojvwFHzgUApcRhoFfJoC59716eYj23wI6IXT4UPKgi2ayUail2eCajgrgsTDT51WVA7ragd0I/eElBEi7ZoWr85u2vWjkzbVzyY5P8HHq63EeCXBzknJmY7j+6U680tL5vZQYtEbYYgAH42vMrui6KUHqtqEuefWtNVw4uY0uuB9WW2/qmiKrQbscSc6x8DElQjM85z1ujXsZXSGJc16lJAf1PGOOiMPg==; s=purelymail1; d=jakkapong.dev; v=1; bh=sSl1Edu0pWTvjDDSZ6TzK9jLEI/rzKKMCvpbszGhglQ=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=CqfZhPnkXLNEZuWi9YLH0a6hz0Kja17MErt+brnTuB+u0aKbVhl+ZHpfqM5xozDMC2bBFA6XopoMrgYhNzyzpdav1KjTg1jkAS/bhzaqWBfC9B84ohmng/8Z/BL3AEUtdrcdsU2c1pAozhECcj3IZhV4renSZMyvctIDMR8qrQKTbrY6qmjIdspgwHx5W+ct3gIyVGplMgVG0LftZqTHC6PXOpBzOke1LAfV5rpGPvC6U9ZtiAtSuDUlZutLy6r7W5HewePm9kuXpimYFlPVlwvTlrGGtQJd+p1yAOVwBvW/MzfCkNO9byoah333aiE9wYBFAjAFNO8yAsk8uT8Z7Q==; s=purelymail1; d=purelymail.com; v=1; bh=sSl1Edu0pWTvjDDSZ6TzK9jLEI/rzKKMCvpbszGhglQ=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -876026964;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 13:25:55 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 20:25:50 +0700
Message-Id: <DNFDVOBQBDFK.1ZD9BF9TQXMSD@jakkapong.dev>
Subject: Re: [PATCH 2/2] iio: adc: ti-ads1015: Add support for TLA2021
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <josua@solid-run.com>, <architanant5@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261208100657.76724-1-me@jakkapong.dev>
 <20261208100657.76724-3-me@jakkapong.dev>
 <axf0in16NpEQx_Mb@ashevche-desk.local>
In-Reply-To: <axf0in16NpEQx_Mb@ashevche-desk.local>

On Tue Dec 8, 2026 at 7:14 PM +07, Andy Shevchenko wrote:
>>  	const int			*scale;
>>  	const int			scale_len;
>>  	bool				has_comparator;
>> +	bool				no_pga;
>
> To me sounds like it should be inverted and called has_pga.
> Yes, it will require to update all other chip info to set
> it to true. But it will get the consistent field naming schema.
>
>>  };

was minimizing line of changes.
will change to has_pga in v2 if there's no further comment on the
contrary.

--=20
Best regards,
Jakkapong Saksrisuwan

