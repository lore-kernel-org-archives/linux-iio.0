Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478315;
	b=4L1W8YdeHEBUSBqoU39oKkUmVBua6auBqxWC1FQs86wYBLevuErdPDyjI+k2KlZFrMU2
	 GP56ITr1F7LXLTyQD46SES8iwtDNl//P1IQe55vBu5eYQ9lEvlKCyaR45eJ9i3yjGp1fS
	 aU5V04BScyA+TYLapP77oJzLenqWH7B8U7voHD4RoRGknW7DaW+VBg1w8E0AfvwM3gKo3
	 3aC4nbS5NNt064PBT/ykpfKtvmmrXxjmxdATbgvlKSyfyU+RyDSv1z6tG+UNYsq4DYAVS
	 fx+F7eeRbiknsVVHPCw/doBVaMcuV4vt2Pz8EikqJMIuc2rsesURxXfLi30P5F7yDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478315;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gK6a08F+CWAflxvqVu+q0SaPK1Dlf6oOoIgPW8yLUSU=;
	b=J5EJpSTGZNqFh6OiT3DeIBXrnfjI8hvwJ7kGa+61YRPo/IKVTq8/pf5oWJgTzVTmwTnA
	 PHcIU6Hca6HqC5meNcshDC0P/DDgriK7zl1OhSH40Uiqel3mmyby+HUYJ+G7dReW9bVZX
	 lqe3XKWtge/Bhj8+TR31WHR+3wQ13zsF8LBMS1SYficROnigD0/d48Jc/JrPPksHFN4Sj
	 KoSoRxRM6w5cC7Z7yDDsQwmiTnksi6aWDJLtRl83p2bn94wQIiQkB1MrtnI2Gih8XKUDh
	 6lACDVnXvrs8UBTkwUdHF+oQ1NJHaZjnFr4csv4Gk289oMoE9m4C+tBRqv506A4+g+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYZzJ73D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC283606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 17:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYZzJ73D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1C4A1F000D9;
	Mon, 28 Dec 2026 17:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478315;
	bh=gK6a08F+CWAflxvqVu+q0SaPK1Dlf6oOoIgPW8yLUSU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GYZzJ73DJswXuoJrfSS1fHkWrsd6sJbZfumvpPjvIL+hS70Onch2Gxzn9GU9GWQbO
	 or43puS3zngyhrCTBHiZM7LDabIdEo5PydaHjnSt9kFnorxwXdzwgl81Q5C2yg3/Hr
	 8nmPCoKuxoL+/+VWzXeb1U6B+roiyoa8u1jWu32jqUplc512BBHqpN+xGVisAGhjG7
	 1H+zTMGG3et+3PueO9qbWzfa5pxblUCqd8JHHI5CCSziz+6ZqLW/M4FWDLaWl0u6sw
	 huhzjaasLZpUGNmch1sFo/F9WkWfjJkbh30UUsB5gACw6SDUxljw1AwAeLAbOiZPGH
	 y51RYLZo6iLFA==
Date: Mon, 28 Dec 2026 17:18:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: humidity: hdc2010: disable automatic measurement
 with a devm action
Message-ID: <20261228171830.219fb19f@jic23-hlaptop>
In-Reply-To: <20261221092645.37213-1-vineet789thakran@gmail.com>
References: <20261213105125.235354-1-vineet789thakran@gmail.com>
	<20261221092645.37213-1-vineet789thakran@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 21 Dec 2026 09:26:45 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> Hi Jonathan, Andy,
> 
> A gentle reminder about this patch, whenever you find the time to
> review it. I'm happy to send a v2 if anything needs to change.
> 
Hi Vineet

For future reference, convention for kernel is to wait at least 2 weeks before
reminders. Also given time of the year many folk are out for a least 1 more week
so when major holidays are going on anywhere in the world, good to allow a week
or two more!  You can see where I am wrt to reviews and whether I have marked
as series as needing anything on patchwork.kernel.org

Jonathan

> Thanks,
> Vineet

