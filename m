Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969297;
	b=hTiNzsdQeWm1Dy+60mseL/GBAOD+mRnDZHBYpg20XzA1Q7btHiHa6OfQC7dtZyMQfyhz
	 wt2QfjmqpKqoQ7kysSRkMm7a3Mdw1qBGM+Nsm0o6TXIXYdFsy2at1A+SynWHzvnov+3em
	 FbJ5f0nzeKX3u9ANXv81qfnzoKImM8ugwHFSWSXdTrvrrMQCl0zu3l6Sg6+Gusf5i9z6i
	 b+potMxMppmjGuMd93bR2FHB7LbI62DYlpaxRRu946SKUBF8Mqn+ErE2mZrP256ykCqC+
	 e9rH/58VYTSwbrz/2p9n8n9xbTHB3QYMXJBRHLfUG9XZaB17/Anc7j8iV6Oh3AHX93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
	b=hC4nML7+klWx0D1DV2OclSRAT6z06zd1K8j/h6zebhbP29r756EQys2JIrJ762atcUak
	 iJuHTNErG7tNULlO3H6sBUlCfnAthjIw8xYv2OTof8gpr53sX6BpXV9vtvy2LfWahz4JR
	 HUlQ6SjmbHa89N6IzhoZ/Pm2prdMqO9/cuAAIQKxNFafERNTBYEBrDM1O1XjxfBjmka7b
	 /ZlnckTkgQzPw0VeuR+rcwAliF09e8AB+3F3MHjDXq26/CXlm2wOo8Un7hKpUdf9jFt9W
	 v0hYAJz/t6ESRtqvg8z3epU13+bDDEIVwpwNUpOq+5rWk8FSN+3Rl3k8pQiluvDKy7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM15tG9n;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06B5606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM15tG9n
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4374385ad.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969296; x=1797574096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
        b=TM15tG9nw0M8qY/5hqb9RovlWhzTuNexgpFQ1Z4K99agf/XWO99cx3LO4SAIj+q6QQ
         /L7kc3w6oowTQrYzEZRsbtTRL74RnU1FMl/B08NgZixIdpIjko/V+FvTaL5z6ykns55G
         VlYsD+OKASzBSQgeq8eC0hmk9818F7ZmqBCmFFJmmtK6SQgJVqbfnfdpjX7q189D5Sjo
         NAcNa7oYf9cmoMyDvu1MrNzTDK77O+s1gCko8or8E2lhPwLNunYunvIOiyPuhxePdJmG
         lThaJEq5COcXs2uMNtf+nIlzakMGDBUtz4nf5mFacDoV/3heOJDlHhN69eHiZ3DBcqbz
         +gLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969296; x=1797574096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGMifnrBNMJswCjDeXLKT6SaP7BijRHfNFmqmfjL/Ko=;
        b=MdkJo9TEGU2FPJDiH35W1jrMDdUJgIOgFQq0hwVaBJLCjGB7J1dsZNQSWAzEZ9r6qK
         UMyhAMfbxmnOLgSQO7gT8w3k7cDTiTZnE/In7RzL+rTGHV8he1UXRzTjqeRD8cHGaF1A
         GMzKTSxkl+yqdMexh7ss1x9093y6/5lahs1a2ehGUXeuM9hb7PtR7U7aGa5OZOK55AVR
         H0TyiPM4Rxw2oETju1+cQB+NR9NGBFZIS7uWFgg69BAlYIEg/lYQQ/Wl85l8uiFJbphK
         bJqlj10rP5aIL3k2yaORLZ0Hp87PkC06S9t/bOO4UPubKSpalmWq62bHN1UTd7DYfbk+
         sdtQ==
X-Forwarded-Encrypted: i=1; AL+hErGh+y+j+E2fYhhJgsvZdWg5jGt0GET8kuuZoajQmdjh1wYy55PINfgIWLjrst8oHjLBDpwk9Izls+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXSdIBuqxHG/yunZWPFiO7pgR8e0J1BtYIP3kHAxQPPOd6pv2w
	VH8pYbwLcvmbIATNL9UA3LlW5Wrm09dhgvJxVbRw9TdCXoo6sTHykS35
X-Gm-Gg: AZFdTZdioFtKWGI6ODLk9ceB9QqwgYRs1YfFG9Kf7h1EBeCuGA0pySjv2CTlUCFvsJD
	gEupxOu7jSkFLGxT/cTrW/qYezwxCfCVgMrst7INIXwXVLRYH6SjvIWsVaFTWDFLz1Qn4psDJ+A
	hu9n+2iQEO91NqqnJNYp0dLcE7LjS2wd1u/2139xL9i/qGo+McfIN7Sf207guTjC5Ny/5NJFPb0
	HyS6ty/9zeVLujyOb4+92yqMtzdB+7jdym45UBtfaMAKc7KvA4wfM10ruYm2MMSM2cC9XiXdtC9
	HFCtDr/6vKq04IGi2fKNZ5GKzLIhelokjCZbY3ck+zYxh7TEudp03QQ9e0mg+Tqajv/Y+loxZn4
	4Y+wGUHnI37hJHUpg6duZD2zsM3QnydjpFbAEosk9Q4fhL29r/vslKnlmfMC5YnaN4JuRowGzMp
	cnpNW63hpYmvW5m982CA5ylYx+Hqv+7B/ZMWGAtdcP64x4EkTUfGHN/sXEEdchgXc8bXldHjYec
	tLJhmKkRke8PF9OA/ft/Fifns+/xhZ2gSV3MEp4XkrR4TM1rCWhdb8UDReLvtIlkoO9CMee+Anb
	kKuuXPGGBg+rcyH3czwA+Ia6xTGaXknk6vGgQZA7qhnf+4u8cVA2BwgVWB6vYlTieijmYraqrtr
	aWQ==
X-Received: by 2002:a17:903:3806:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f47b8f0340mr16910555ad.28.1796969296035;
        Thu, 10 Dec 2026 22:08:16 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:15 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 09/11] iio: adc: ti-ads1015: use managed runtime PM setup
Date: Fri, 11 Dec 2026 11:37:13 +0530
Message-Id: <20261211060715.22557-10-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Use devm_pm_runtime_set_active_enabled() to combine setting the device
active and enabling runtime PM.

Previously, probe explicitly called pm_runtime_set_active() followed by
devm_pm_runtime_enable(). The managed helper changes the teardown
semantics by associating runtime PM enablement with the device-managed
lifetime.

The runtime suspend and resume callbacks only update the conversion-mode
bits through regmap. They do not manipulate runtime-PM usage counts or
other shared resources such as regulators or clocks, so this change does
not introduce an additional runtime-PM reference or resource-balance
operation in this driver.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 2cc93657f8b01..ba5593887a445 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1061,12 +1061,9 @@ static int ads1015_probe(struct i2c_client *client)
 
 	data->conv_invalid = true;
 
-	ret = pm_runtime_set_active(dev);
-	if (ret)
-		return ret;
 	pm_runtime_set_autosuspend_delay(dev, ADS1015_SLEEP_DELAY_MS);
 	pm_runtime_use_autosuspend(dev);
-	ret = devm_pm_runtime_enable(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
 		return ret;
 
-- 
2.39.5

