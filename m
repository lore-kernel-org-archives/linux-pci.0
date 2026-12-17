Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535525;
	b=c4tTth9lRk1S3NL5jjGpBin8yCyN40XUUYmwkO4rsGzk7Cm9bWRnX/ZIqZOp8xixFfa0
	 uGNE/nXTqurDXJQmYv9EhfoAt7qd7hsb4/Qu+XB7XNOoyeRB8HwfTS0O2KB/gmYn/ersf
	 lyPfuzYL5pS3DQEdsnWALwTxCkre9XVejkSA/FNUIJZJ8b4UTMDBww+AA6FGqRMB9RNaM
	 Ed40VcX3tqse00scKxmibByfuSm3JVL7rNPP+1abLMepWYi3//eRdYPes470DjbzsbeE6
	 oZB1XrnA+gbz2Suus8Am5Q/1GYi0acM0SXDqDOWNROvTsQl85bUV9y0n3AlOu2AkCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
	b=q0NQw5+EzKdfqsCunNmZ4KgUQDfGMR0rxZf4jDS5DkBJKnDyq0JI+WuaJZ5UURtzfktX
	 MW23D0i8PZ0udAJjcr4eLUKpJ/l/wMyQ1FWl9xoFV23QBR0RGRMg4j7k9tunC+FvNeczq
	 AQdfULD81rNNZAMxtovk+gKpLm40eo06Zfvauvk2O6fdsWjTBHTUWAPZ45+qP5D/49UcO
	 KOKE3QU6d7xjQnM7NAulmZo1In3g6v6CH42jX7n6Zbt7n4soQMwQsCyk75L7c+OP4ytZq
	 7NDtrsA+zo54qf/WrCrAAv+koIhZPVVhecWHRbdoXpmX8egOZmBtsc9Rr3pQAIMuZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF3A606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJsp8cKs
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f429e7f22eso6685ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535524; x=1798140324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=eJsp8cKsW26Mz7Pll3CFix65E63+GRi5aIpHtbbpyHBvATqALE2UesL3vPROZGJbgb
         8xjVgcG1qCy+Q8/U0zOLKxAInmnBARAaY052tiKI7YmswN3NInx5PY3bVQqN5J3ybTdP
         5Y86QJWPwPaqRYPbyylL8gZ6OXd441mMVKNprGg2vE+0PCARwlY4Aav73lfUC2N1Vzce
         hdsTzWsgPYEd1pEFEiA5vNwwajbdItNKQMMgKaZ9PQKPQveb5i9FjeCgJgGleDV7AFQh
         EKCwM5Sq/mTcf4QY7b89DbaJo0Pe6Z+d+ceoFf9MC2QGtbV3iG1HloaU2rEnv0tCRAzL
         dqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535524; x=1798140324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=ol1Jb7+psakBMI+DbSujr+FyM8lJ8W67mCA9/hlLKkmDWPCk3tixMtZprOL7kBqDPz
         pBrC/qWObU3e6tyfxS/3eqzlybb/gyjKu/VKtRsaFfgx8tqKGsDQydBSTR+3+sXPvxNO
         rHHmT9eOEVXqhjeXpcIPbDrnV1UAlcGs/QJdTofGB7VF2nPwIukSrgSeoQRJyw2Rcdvm
         YvdDiyPV84+nJUzOzcTcpK1emsnHNERJHp98WXhqtW7+0mIaFsi9OSim+htezxgjUsdX
         88dhklx/mX6QdvsAuKWIElmbrGa/85SZ7OmVnXV7v8XdYHHDvSjmSh82nO7G268xWhaM
         9TDQ==
X-Forwarded-Encrypted: i=1; AL+hErEtCIpw6NnwUVfQzprZuzFVS+iVfUOytKm9AIceD9VAl1u2JmI2k/N8k1OdiMFzID1zZnNlYlODYwI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc1D3pREQmNLRovp+oDqATyJJNqODx6FffLo83AAMKrS/qariU
	BYFlncYrKBSk/9zaMK/iFW0xP/fVh51rDHrPPFYLnJ/UbgDvypvvhthEsqWqf6tE4A==
X-Gm-Gg: AZFdTZeuS57BNuxFpXhF1EmvGN5WsVuT481hoSfNaXHsD/oBr+lw17BH1scevlwp6KN
	4ViVagi1HYobSW7bk47Ovz1tVcOByNs+pROT+e71lCFEMe5CnOd3wKLIvB3ed92fHbNFASDHFcT
	uM26QiA+4f/If8qTlDCeP+uM2pev177ATMVV3z5b+pkWdoTPWzleSIO1rL7T8fUXRpJx6e/5oBt
	IksYsXBJf5c5PvQbYGAD65r/NeKP9Ls6KGSYhRB0QSNc/G6Y1xQad4/P3djqRea4wjfm/1di0Pi
	dhmzAwfu1benv7Oh43tiijkorJ84XezPKmWLRw7MbnqdPSU4zF3J+4KNj6dY6YJEtxqIJUYRhQt
	VvRk3mkl2fkTz1uSbUmkyllr2B5ngk11VdRqwOxsbA8o63HMWSHrjaDJ6s/xQKEwLjVttjCYJ0m
	uYovLBOgIvdB0SORAgz5Wxyrlrt2NgIFEzYOZQ/7cmWsPqPgHYHfUSjrrEs39wUG9C93voQkm2w
	BCaGz7mBoVzfpdnjoCojGaBsXb/oQttXQj49oCfCkqnS3NbFhHB2Y5PKuFp/UgrulTybzRHPZDT
	nAYG9ibXvnqiiZqxQobSCOTrCif9slOt4XdA0VjTbe1ZWDw/U7pNqkSL9ZKpal9fVk5qh7dzLOp
	TBxLzbXfZ57nS
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr559555ad.13.1797535523556;
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm6831275ad.22.2026.12.17.11.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Date: Thu, 17 Dec 2026 19:25:14 +0000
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
Subject: Re: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Message-ID: <ayQ3GvUiv0i6tGy4@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-3-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-3-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:21PM +0000, David Matlack wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
