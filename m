Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535593;
	b=c4NOpghre7OTGYOc6H4SfY0KIy+IZrdiXbgIv4S3WmDOvt/AYFhcmdeak1APuaV1iSAy
	 jLSyZqNuTB/DajexBEQpRaDesphFIZ9yqwyr35oGmsuAZps5rKLKrbz2pxHA+vw6NjiMz
	 JkpmIH8ZnhI6K4xxiCxxwTisevMkixlCgehrsuM+GHeiP/B6/R0nscxuf6pZ1CAcGXYcB
	 3o3m6nwgPWN7MEXuacdByN5TYiJMLC6A5SWlqj9fyjJJsDqRiyCnFI9MID3dK6BIUQibL
	 psSomcvNML4HTPEjXv2e6xMJvyr91l9opA4Pa5ay3OfvrE2mH3kUzLATbuy3Xh+myiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
	b=PEuxjXkoWxmMzZrEEf2mxgZAku8SI47oBiAtp7TXGDRorLtPvGi1npAYi+VnalgEJUi5
	 XV+P5/78Oibcu6Fzpprq7RQDva5sdtMhFarq9eeqPHiHmkqeVMN0Fs6Ryq+pYXsZMQpPz
	 NqdcH94pED/StAuYhGZ/cawlTAtjar7CtH6yEV3ZqgsObLfG7EfQOdpH+v8xCtAnucMx8
	 2BSTD37ZEhLagpadtgUgw0UsbaQU0h3L56UyypYvHft22VRXUUrj59tyHdMdxB//xSnQC
	 xqR+uCTEZ+g/pJCDOG3DOIGVgGVu+EUiU0JTBiA86PG74Nagdimxqy0usUYtcnjjWOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB55606A688
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB55606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYuVGCnl
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so6435ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535592; x=1798140392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=HYuVGCnl9mSEppMwZ8WsnJ1KftqRRl9wc9tQHA07M3LjVOTEC/hDSZdpYNkkZtimUq
         cArKUvM3c+3YEcer+skK1JU46sDw32cXeW3KZri77reXD6TulVWB5V1yQ0KplboZCpFW
         +QIF1hOKraDc3UIwd+kLAdYnZxf1khBLaS/jWb1PKvg8fIo/jWq3rORwbxZlPuQT5Ps4
         pQ9Mqi5A/ZS05DyQ2HqHRn3aarvu5NktAMghCCe+xmrzs9ldM15MqPLpu1hI7lLx3WQz
         g+LyM7027eFfolvkcls7Koe4xi1oMMmasYmg+czwChmECjPoJp5HJsLAvD8H6hXWrzWp
         eHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535592; x=1798140392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=djQ0Xl67mWUUT+Oncy8wAwvEplqN9ix5kUyxfovaWF1T81BEzs42FpbQDR6sbcaf6l
         jhUaehu1dV5qmVzXM6q/Q+uqYX38qg+hvGlK155NQvhXZDq62LRcMPirpT7d+EdqX8EY
         D36nhxktdIwOThT7mSKSQJ6nDTxJA7cy8TzbZwckyMAzsMtvsu6cyo824t6adDDdDC7A
         9NKVHSLEgfiEGjsq2iuk/gM+Drh4c/ytuea3CkKThkfarWg/MKLXaDoRElI+fcFtUjkW
         ncOYjzxNgvyvupyRODjStEbgvsGuCmHAp57Ki53NHBmuVVUr0SaIr+/pxICs/qkBjkJA
         2NYw==
X-Forwarded-Encrypted: i=1; AL+hErEKVBAH+hSz7aZBrO+u0NWs8jpV0+R3vADa+AtqaWW9e6t6SLTGY8oVCro7K9oa50SduEwIY5pPTSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMOf8waFTUtNIzZ5vVRNmjyFJm0SVJGkSOAXDt6gIHN9z+bZon
	wBM9nMsBOov1g2o8TU4ZGaliW7y6PKXyv4uaP2U0OnoJdsGas8qQnqkmBlR/VRGBMQ==
X-Gm-Gg: AZFdTZcpXU/LwVxG4grltFQnQeWBv/ycUyVCtwGumPqHMkLDPjWH0KG06Mr80Y6hjG2
	1To04aoD3OtEqucP4ggd4AkJD4sxgE0sOvFLTLZDheuNg21WJT4fYUHgDLH0MDxi4E/dOF3ro/2
	bCrMshhOmQAWInnq0RmBQjwI5yi6tCEP2b7LwIdcwnrUc4u2GsRaSa/Uar0TVrKPPVuYpHxEUFA
	B9SySVhMe6nkpBBuYvdu4rJQ0GymiM9bZxIkd4zNQxU5szd/iZuENk/xwbwtIFwcHT7q7bf2/Ch
	MdpTxWl/1wlowKoKtNF6NvwwrRPeu+4grU1Vs+tu2B3aC7axiAjsx/qt+hNXldkm2czz580t06Y
	Y6HSjvcZNA07++/nxwB9ajaHzevEOyeoP6W3z7mEJ6z1ojmjNL32hOBZEszbjRXtWxxOycpuS+f
	b4TYZCZ5t8D0qjHegxyRTenWMq1zHqLO0dATXXd04w7rTorLmCSlfAJ4Nv0F5rLV/anb1FPj/mS
	SowdRva5dGe9cP6H/+X3MZ9qQDILyuDf+wuKiSXoodkutM0STk4nVwEt7NWIgOm/rtHl+ixPxB4
	ravIQnpGjQThtdwjEcf1O5Ve0UB2tDP6JjAwvgttA0bPpzcoxkfqcK3/lWjZhnnKQuDTK9e4jgd
	5T7A7vr3KV+W2xg==
X-Received: by 2002:a17:903:32c5:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56723de63mr523525ad.18.1797535591389;
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17413905a91.5.2026.12.17.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Date: Thu, 17 Dec 2026 19:26:22 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
Message-ID: <ayQ3XpRDQaapCKli@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:22PM +0000, David Matlack wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
