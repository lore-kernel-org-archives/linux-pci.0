Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295514;
	b=LUR/TXJmrjJmE26fvl90L2KYLZUw06lNj8Ize4cloZpd8ePi/vm5y4Ck4SVUqxQdpeRk
	 FgE8e5GEhceIBgTOe5KRT7U11zEda7xO6lvfL1QB8nOw6q6Zap280J/OOwttVkj1KX+S3
	 TWz2D89tQaJDrzf5w1rIevghx3Cz2zy8ragot64PT7HUzuTuG30tOp1syekSdAhq9jwR5
	 3bzlgjbvVgdSVeHK9B2p2B8F9YUs4YJJFjF3wBQAbvSZ5M6EH9Xykmaa90vMvbMWK51ff
	 VtY65Rxc6bcLrc/CItcanNhjdCuvmxR6GErMnZ7lyOC/k4MGZRGGGAlW1Ff2RyzALTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=FbBYx5GudjkagPzpqCU3v9vt+WQeOyRioP3hGoQ+pNE=;
	b=TBRX/J5j8PjuXyZ3gQKmGwwHKTPuj8WPTzbzBzPerbNt7TJKuIP96wxYbVC4wjIjoZJz
	 Cb83yV/1Q/6PDSizCSo0Wllgi8JZJd8LioYq6WyP5Vx+Vng10ABCMMftNm1urp1V7TWfs
	 dKdbDXadmSU4rvBcLk3t4lDz/FsYsnMJSxrAk/7m4AT6e+gpGy5900JuHTvKZbLFZ8cW+
	 HirlwPRAi9rL7m2s+JzwWbRNovnTfVJT/g75xkhEdfErHNO8rpshZ1AfdSh30l4mW7z6B
	 VTpXCWI6CcX3t7nk7B5Pd1RWY6MMuf8q7CmyKNw4aOPHZf6aEpJuimR4Nv7loDhBu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqsxdKD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D47B606A688;
	Thu,  3 Dec 2026 10:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqsxdKD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9023D1F00919;
	Thu,  3 Dec 2026 10:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295513;
	bh=FbBYx5GudjkagPzpqCU3v9vt+WQeOyRioP3hGoQ+pNE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UqsxdKD3BMulCjOVrQiBp21wesb3YIhyW/dViA7EWg5YRk4ZlXTOV6OBsWQYOiy2V
	 2gbBwjCz4XHxGmsH3x+GU885UPCQ3Mn6y0U5/UlkaGMLAte+ONo6UGXloQbBQCSGnE
	 9jHcwbE0soztDu8KfmuUP3kfWXU4aXWxaRWpDIggrigP7xzRUZ4Dv25I505FbKhCR+
	 3jkvx8/qbSiICDc9GzkvfohJhgoxuEFtR5TffpfQD2BoUbRG1FgYGfY0P7Y3fyRa9Y
	 +8YDuFSaISURb0qkulPIpcKv2bDllr8itd/8IMFd7fKokdDA3qnCxLAsNyGr7GCnBw
	 GfR5MMDACo2OQ==
From: Pratyush Yadav <pratyush@kernel.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: David Matlack <dmatlack@google.com>,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org,  linux-kselftest@vger.kernel.org,
  linux-pci@vger.kernel.org,  linux-riscv@lists.infradead.org,  Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti <alex@ghiti.fr>,  Alex
 Williamson <alex@shazbot.org>,  Bjorn Helgaas <bhelgaas@google.com>,
  Jacob Pan <jacob.pan@linux.microsoft.com>,  Jason Gunthorpe
 <jgg@nvidia.com>,  Josh Hilke <jrhilke@google.com>,  Lukas Wunner
 <lukas@wunner.de>,  Mike Rapoport <rppt@kernel.org>,  Palmer Dabbelt
 <palmer@dabbelt.com>,  Parav Pandit <parav@nvidia.com>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Paul Walmsley <pjw@kernel.org>,  Pranjal
 Shrivastava <praan@google.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Samiullah Khawaja <skhawaja@google.com>,  Shuah Khan <shuah@kernel.org>,
  Vipin Sharma <vipinsh@google.com>,  kexec
 <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
In-Reply-To: <axEgAvVcYmO606II@infradead.org> (Christoph Hellwig's message of
	"Wed, 2 Dec 2026 23:53:38 -0800")
References: <20261202003955.3607156-1-dmatlack@google.com>
	<20261202003955.3607156-2-dmatlack@google.com>
	<aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
	<axEgAvVcYmO606II@infradead.org>
Date: Thu, 03 Dec 2026 10:58:26 +0000
Message-ID: <2vxzzeumtyul.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 02 2026, Christoph Hellwig wrote:

> On Wed, Dec 02, 2026 at 09:22:05AM -0800, David Matlack wrote:
>> On Tue Dec 1, 2026 at 11:18 PM PST, Christoph Hellwig wrote:
>> > On Wed, Dec 02, 2026 at 12:39:38AM +0000, David Matlack wrote:
[...]
>> Can you say more about what your concern is?
>
> The concern is to add dangerous exports without in-tree actual users.
>
>> Is it mainly about which
>> modules can call these functions, or about drivers registering Live
>> Update file handlers at all? If it's the latter, I'd like to understand
>> it, since that's how drivers like vfio-pci are expected to preserve
>
> The main concert is adding it without a real user, which is a complete
> no-go.  But even with a user like vfio-pci (which should have been part
> of the series) this looks dangerous enough to not be exported globally.

Why do you say it is dangerous? What's so bad with modules being able to
register with live update?

-- 
Regards,
Pratyush Yadav
