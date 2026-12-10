Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918405;
	b=Tj3eoqgcXY9VIM3Jjqi/ztTeMHfpLUeSIsGGxg00ciBrMpheiRk87u29DKkyoSfz0Cst
	 fgv2WLZJkAHeSFhH6lxex9WNKwxIc53dF7/GrjRlsR4+RRRXiVJa4e5mV8mdJ3Anbhrmx
	 OOXnyi8utBHZjWCzdKEbN1fNAsXKtdGi3NIBIEAY5GvYUBkn2LauHm8fQhyWybsWN/wpt
	 6CIyWbW/LSiz+S5yZjRAPOiLDMifCrprOO+IhY4N+CxQHs98gPuH4KvAO/Bbb7B9KhLvi
	 fyFe6sMaSnQUsnOoG1SdqdW55Q8WWIhbqZnUT1nFWay50n05B032N5oCpTNPIc1XDPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xP19zc6zCCEMAA3LNoLmv4UMcCQoL3vKdcJgpRR1XMM=;
	b=YxKOEYUxd2EOx7sjHyadv+8el5+RvTErv6VsXBVohalter87g+YeLa1O48YKN2oGCUS4
	 rVcnvNFdm/WComBXLLnrUSQfZrw33ja1DOEFY8ApM50OFoJ/kR2uFq9Dl0PiwnleJHw/X
	 lYPE28sVuroo7tefLPcs167HkD8/YSjw7UxErj4XUtACxcJnupqZBsK/XfGGfJ2G18pis
	 p3UeHPblqsxId7iA5UkXST6MXI4kK/k/z26+v7eoW4mMhAMUADT2ahvl//uOZWiWrLYPE
	 bbR2wj6gm/a7AcswWJAhTFullUbTXmyFG6TSYMZLSAS/nfB/llVmcWUnUY5Hz2BifAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy7g9oRS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441D4606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy7g9oRS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so3333006eec.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 08:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918404; x=1797523204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xP19zc6zCCEMAA3LNoLmv4UMcCQoL3vKdcJgpRR1XMM=;
        b=Xy7g9oRSDY7YqcDVF1MMLaaRguvzhfxPM2f7OnFiApBN9H24Gw8OlxUBMGhkaKkciO
         eC/N8n/2drqqfdS5Kvi05ASVLUD1TMqBmDFFGoZJW0Z1jwxt7/S7Opp9SrnfyxkxHZq3
         iCYQZA53ACj9QQKkmbg/fKQSheauWDchwQztoJsQ9w01gpI1y5m3O4aLzHpxpjYroTit
         qauQe4rkzqvALNMrtI9LGvQlZ2du+Nyu4Kbege8KFIgOOpZzaskcUTDAznuW/GlpU3jx
         DT8oxQnBoG6iQ0isZUiUZbcVH3eztmM8xAVOB+AC5NLFSZBXIiouSHSDMRccJ02MbEcD
         0kZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918404; x=1797523204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xP19zc6zCCEMAA3LNoLmv4UMcCQoL3vKdcJgpRR1XMM=;
        b=Muo2FYLn/xU8OhojwMG2BmGj/Q1F7qziKEiQr+KR5qdO5C2O7vFlAzce9jK5vO4bXi
         CvATdhIc26RUFIIx3t3J49audh/+FTveNkMS4zG9K7qifU7pSm1lKerumfsM3mtw4u9J
         YDs4jh5mKbxSid0HjhadIFEcx0Ytg2P8TRaGu+EWo1UTxHwdogRASI2U8uMa9RvYqXVK
         QDeI2zF5EOiMp1AmlhOz2G+N0ouJQuHFQPSnSyYhOlZfWxsHRSRIUKcSAxZSXxTc4EB9
         BqBWVUhCYXCh8TLss+HxAh2zxE1dul+7KgAVNDZ8w2MTErF6oE92YTeZQ56kmDgFWJnK
         jDoA==
X-Gm-Message-State: AB4q+uF4XsW0d+6gdK0Alig90RLo9lUINoSkSx7xiZbOL6Ubf0ERtVZu
	lXt5YiicSWquxdhqFbYVhaCi+6CP68yWpYGrocytJnheCAj9jLIZLo7kIhb8Ng==
X-Gm-Gg: AZFdTZevIuXo5Dz2JuFHMbyLr5jfDQv33XkW43ubAdcGRVXL+sCOPxAgk/VQQ4YLLqJ
	OssefYT+gPhnx+pQ3aTerrW+MewjTcTK+IqXfF4U2pXTL+RDbq452kEOeEYKsJHR+AcM2KveHiw
	mkukQ2SuVEyHCXu9a+2rk00730ywUYonhg5/XgMl0Qz5RnL3EQrqKJo8TWF22ytHDpv4g27P+dX
	A7VA0JDJjmMdrgPsI4f6cxfCqLo74RKFIsWisNjr4FKzmxlsUz8+q7VbbOqj3y31oVQjBeLj7V3
	FklTk4YKSPbhLGWs82gIPjE5lT8wCPh7mwpRtTNZNxMWi0NSFOa8cQXzliadcuxNcrvXkTx8IMs
	O5EIcKAbiMnI6L0q9YogSi/d6FHcSm95/SRDbSW0lPLK0tcYfuEdpmzQ7GlS0RY7Gm5gipdM9RD
	/CxGf1UweklJFD/hIdnyX0qcHLAjzfDYR26FdQ7uwf/a0M8LAoKN963Duu47pa5SBMtqx9Eoqbw
	80EVyZxa6GPCgtj1PmkfM4b92UWXXkvhgQazQ+Hfrq0ICERVj5tX+hxxXiPzBmpysLMu6z1M5ti
	HasRDpPPvlbeeXOTTpDEKk3u/ZA6gKxPP+4eHWeB
X-Received: by 2002:a05:7301:fb89:b0:389:147a:fc4d with SMTP id 5a478bee46e88-389bc3c66a8mr6157980eec.39.1796918404161;
        Thu, 10 Dec 2026 08:00:04 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm22051406eec.12.2026.12.10.08.00.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] iio: light: tsl4531: Use local dev and dev_err_probe() in probe
Date: Thu, 10 Dec 2026 15:59:40 +0000
Message-ID: <20261210155940.83224-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tsl4531_probe() already has a local struct device pointer. Use it for
the remaining &client->dev uses in the function too.

While at it, use dev_err_probe() in the tsl4531_check_id() error path,
which is the only error message in probe().

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    v2:
    - Use dev_err_probe() in the tsl4531_check_id() error path (Jonathan, Andy)
    - Keep Arnav's Reviewed-by; the only change from v1 is the dev_err_probe() conversion
    - Link to v1: https://lore.kernel.org/linux-iio/20261206113424.94257-1-vineet789thakran@gmail.com/

 drivers/iio/light/tsl4531.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
index c7de208e3e54..14c963579b83 100644
--- a/drivers/iio/light/tsl4531.c
+++ b/drivers/iio/light/tsl4531.c
@@ -178,7 +178,7 @@ static int tsl4531_probe(struct i2c_client *client)
 	struct iio_dev *indio_dev;
 	int ret;
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
@@ -187,10 +187,8 @@ static int tsl4531_probe(struct i2c_client *client)
 	mutex_init(&data->lock);
 
 	ret = tsl4531_check_id(client);
-	if (ret) {
-		dev_err(&client->dev, "no TSL4531 sensor\n");
-		return ret;
-	}
+	if (ret)
+		return dev_err_probe(dev, ret, "no TSL4531 sensor\n");
 
 	ret = i2c_smbus_write_byte_data(data->client, TSL4531_CONTROL,
 		TSL4531_MODE_NORMAL);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
prerequisite-patch-id: ebc775e205bba8f865def035673350511aeed8ec
-- 
2.43.0

