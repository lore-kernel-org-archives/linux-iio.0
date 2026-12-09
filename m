Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814278;
	b=Ig8TePefbOWXNqrab/tWa9qpzP4a6qdDNInhwOinQQSNH6HYXNKEByep8OyqM9nm6SAE
	 xWvvjyCb6JyJ1Ec/4VI6hO+chZC8gEd4OqLm54PYeHvl2s/HvBAQ1yWT2jAdkrN1D14QY
	 j+GIVHMqfq852Q3Xfzdd7xb2FM4l43R+/HCNKHRHZEJoqEdohbPFPZiCpwefQlUhyiJql
	 FP/xVTEBRwd4r6vvdvMWxFTWlLzguLXeXZrF1bu1CTYjuC938nceKjauWyhWZ9Eegfc2Y
	 RMZ+dgRC9kPqgPXEFpr44XsSvmi6fgy90fAL+y/6aYFeFjPbxVW15wNcTI/14gGt9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814278;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oPSWO9Hi994iEa3yAjwwfYQA/Y8g6+A6O8xFMpv4YpI=;
	b=HQ7dPToVZfabkTJb4vfHyrcu6b4zvYUcKPMhoqKZx/cxWv+F1k6WGw9Ut8QAwEfSsfuN
	 4JdQsi7BytuOWf5OXk0IiHHPShVq9cL143ovqIenS1gIMS/1sji2rs6gtjZNFuHiYOS44
	 yT4SsIev/Boj+V8YvnJBuSoKKCflejKEDFAKxFSZtTLViy3mZdlbvawhA/HZPTj793hHC
	 tugV+dhB+to9+wcfIeOhMHlQAn4vO2oyV0BZQdX4MCamw6BozFub2NtmHWh8nYyFUNbQM
	 q4RacYKbYVmpZSEOJv3+3dN+kCZ7VAdQtzG1EAGTbGtGO+5sYxmy/xQ+l9vvT7fF/XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TDTCBWN9;
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F49606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 11:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F49606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TDTCBWN9
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U/N5UINuUHezOcOZGFSAnKvh1F9+nJ17rjVx6TxH+BM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814275; v=1; x=1797419075;
 b=TDTCBWN9UL04gEjrX+neLwsTMvA2LxLZQvozVwq1MuuK5mPl3AZVDKQqvnytcQOgjlEM5adQ
 QhOCauBOv7VhRaTnh2DKW7Wp+3L+hJpNgk00w3G9nqSrjMMVGuMxD/gWHzcM3duoZThu6e6/ZdP
 Eh8UfTvSLQsm67bE4w2GHkAg=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d6cbd80d72c3789a;
	Wed, 09 Dec 2026 11:04:35 +0000
X-Mizu-Trace-ID: d6cbd80d72c3789a
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] iio: accel: stk8ba50: support mount matrix
From: Siratul Islam <siratul.islam@linux.dev>
To: He Xin <hexin@hexin.host>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
In-Reply-To: <20261209-stk8ba50-mm-v2-1-15588f022d0b@hexin.host>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
 <20261209-stk8ba50-mm-v2-1-15588f022d0b@hexin.host>
Date: Wed, 09 Dec 2026 17:04:16 +0600
Message-Id: <179681425682.7483.11312786095610339702.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796814268; l=1791;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=U/N5UINuUHezOcOZGFSAnKvh1F9+nJ17rjVx6TxH+BM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QClYsGDd3ruz22N680XMH8YLVU1VgGEkxtWIqGcWqC/I1jfplLy1QJb99Nb8DBC4/YJFkcESoLl
 U3qnCk2aftwk=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The driver ignores the mount matrix described by the firmware, so the
> orientation reported to userspace is wrong whenever the sensor is not
> mounted axis-aligned with the display.
> 
> Read the matrix once the private data is allocated: try the ACPI "ROTM"
> method first, fall back to the "mount-matrix" property (devicetree, or
> _DSD on ACPI platforms), and expose the result through IIO_MOUNT_MATRIX().
> 
> Firmware shipped on the Phytium D3000M tablet describes the orientation in
> _DSD "mount-matrix" instead of the pseudo standard ROTM method used on
> other ACPI systems, so both forms are supported here.
> 
> Tested on that tablet, sensor mounted rotated 180 degrees about X: without
> the patch in_accel_mount_matrix is absent, so iio-sensor-proxy falls back
> to a udev/hwdb override; with it the matrix from _DSD is reported and the
> orientation is correct.
> 
> Signed-off-by: He Xin <hexin@hexin.host>
>
...
>  static int stk8ba50_probe(struct i2c_client *client)
>  {
> +	struct device *dev = &client->dev;
The convention is to have these in reverse xmastree order. Maybe
Jonathan can fix it while applying if this is all the issue.
>  	int ret;
>  	struct iio_dev *indio_dev;
>  	struct stk8ba50_data *data;
> @@ -395,6 +412,13 @@ static int stk8ba50_probe(struct i2c_client *client)
>  		return -ENOMEM;
>  
>  	data = iio_priv(indio_dev);
> +
> +	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
> +		ret = iio_read_mount_matrix(dev, &data->orientation);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	data->client = client;
>  	i2c_set_clientdata(client, indio_dev);
>  	mutex_init(&data->lock);

Besides that LGTM.

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

